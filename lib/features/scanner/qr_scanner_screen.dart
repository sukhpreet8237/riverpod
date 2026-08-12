import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/app_toast.dart';

/// Universal QR / barcode scanner — reachable from the app drawer.
/// Detects any code (URL, plain text, contact data, product/exhibitor
/// tags…) and offers a smart follow-up action based on what it finds.
class QrScannerScreen extends StatefulWidget {
  const QrScannerScreen({super.key});

  @override
  State<QrScannerScreen> createState() => _QrScannerScreenState();
}

class _QrScannerScreenState extends State<QrScannerScreen> {
  final MobileScannerController _controller = MobileScannerController(
    detectionSpeed: DetectionSpeed.normal,
    detectionTimeoutMs: 500,
    cameraResolution: const Size(1280, 720),
  );
  bool _handling = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onDetect(BarcodeCapture capture) {
    // Camera keeps running the whole time — stopping/restarting it around
    // every scan is what made this feel slow, so just gate re-entry here.
    if (_handling) return;

    final value = capture.barcodes.isNotEmpty
        ? capture.barcodes.first.rawValue
        : null;
    if (value == null || value.trim().isEmpty) return;

    _handling = true;
    HapticFeedback.mediumImpact();
    _showResult(value.trim());
  }

  Future<void> _showResult(String value) async {
    final uri = Uri.tryParse(value);
    final isUrl = (uri?.hasScheme ?? false) &&
        (uri!.scheme == 'http' || uri.scheme == 'https');

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _ScanResultSheet(
        value: value,
        isUrl: isUrl,
        onOpen: !isUrl
            ? null
            : () async {
                Navigator.pop(context);
                await launchUrl(uri, mode: LaunchMode.externalApplication);
              },
        onCopy: () {
          Clipboard.setData(ClipboardData(text: value));
          Navigator.pop(context);
          AppToast.success(context, "Copied to clipboard");
        },
      ),
    );

    if (!mounted) return;
    _handling = false;
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        fit: StackFit.expand,
        children: [
          MobileScanner(
            controller: _controller,
            onDetect: _onDetect,
            errorBuilder: (context, error, child) => _ScannerError(error: error),
          ),

          IgnorePointer(
            child: CustomPaint(
              painter: _ViewfinderPainter(accent: theme.accentGold),
              child: const SizedBox.expand(),
            ),
          ),

          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _RoundIconButton(
                    icon: Icons.arrow_back_ios_new_rounded,
                    onTap: () => Navigator.pop(context),
                  ),
                  Row(
                    children: [
                      ValueListenableBuilder<CameraFacing>(
                        valueListenable: _controller.cameraFacingState,
                        builder: (_, __, ___) => _RoundIconButton(
                          icon: Icons.cameraswitch_rounded,
                          onTap: () => _controller.switchCamera(),
                        ),
                      ),
                      SizedBox(width: 10.w),
                      ValueListenableBuilder<TorchState>(
                        valueListenable: _controller.torchState,
                        builder: (_, state, __) => _RoundIconButton(
                          icon: state == TorchState.on
                              ? Icons.flash_on_rounded
                              : Icons.flash_off_rounded,
                          active: state == TorchState.on,
                          accent: theme.accentGold,
                          onTap: () => _controller.toggleTorch(),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          Positioned(
            left: 0,
            right: 0,
            bottom: 64.h,
            child: Column(
              children: [
                Text(
                  "Scan any QR or barcode",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 15.sp,
                  ),
                ),
                SizedBox(height: 6.h),
                Text(
                  "Exhibitor badges, product tags, links & more",
                  style: TextStyle(color: Colors.white70, fontSize: 11.5.sp),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── VIEWFINDER ──────────────────────────────────────────────────────────
class _ViewfinderPainter extends CustomPainter {
  final Color accent;
  const _ViewfinderPainter({required this.accent});

  @override
  void paint(Canvas canvas, Size size) {
    final boxSize = size.width * 0.7;
    final rect = Rect.fromCenter(
      center: Offset(size.width / 2, size.height / 2.3),
      width: boxSize,
      height: boxSize,
    );
    final rrect = RRect.fromRectAndRadius(rect, const Radius.circular(24));

    final scrimPath = Path.combine(
      PathOperation.difference,
      Path()..addRect(Rect.fromLTWH(0, 0, size.width, size.height)),
      Path()..addRRect(rrect),
    );
    canvas.drawPath(scrimPath, Paint()..color = Colors.black.withOpacity(0.55));

    final cornerPaint = Paint()
      ..color = accent
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;
    const cornerLen = 26.0;

    void corner(Offset a, Offset b, Offset c) {
      final path = Path()
        ..moveTo(a.dx, a.dy)
        ..lineTo(b.dx, b.dy)
        ..lineTo(c.dx, c.dy);
      canvas.drawPath(path, cornerPaint);
    }

    corner(
      rect.topLeft + const Offset(0, cornerLen),
      rect.topLeft + const Offset(0, 12),
      rect.topLeft + const Offset(cornerLen, 0),
    );
    corner(
      rect.topRight + const Offset(0, cornerLen),
      rect.topRight + const Offset(0, 12),
      rect.topRight + const Offset(-cornerLen, 0),
    );
    corner(
      rect.bottomLeft + const Offset(0, -cornerLen),
      rect.bottomLeft + const Offset(0, -12),
      rect.bottomLeft + const Offset(cornerLen, 0),
    );
    corner(
      rect.bottomRight + const Offset(0, -cornerLen),
      rect.bottomRight + const Offset(0, -12),
      rect.bottomRight + const Offset(-cornerLen, 0),
    );
  }

  @override
  bool shouldRepaint(covariant _ViewfinderPainter oldDelegate) =>
      oldDelegate.accent != accent;
}

// ── ROUND ICON BUTTON ────────────────────────────────────────────────────
class _RoundIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final bool active;
  final Color accent;

  const _RoundIconButton({
    required this.icon,
    required this.onTap,
    this.active = false,
    this.accent = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 42,
        height: 42,
        decoration: BoxDecoration(
          color: active ? accent.withOpacity(0.9) : Colors.white.withOpacity(0.14),
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white.withOpacity(0.25), width: 1),
        ),
        child: Icon(
          icon,
          color: active ? Colors.black : Colors.white,
          size: 19,
        ),
      ),
    );
  }
}

// ── RESULT SHEET ──────────────────────────────────────────────────────────
class _ScanResultSheet extends StatelessWidget {
  final String value;
  final bool isUrl;
  final VoidCallback? onOpen;
  final VoidCallback onCopy;

  const _ScanResultSheet({
    required this.value,
    required this.isUrl,
    required this.onOpen,
    required this.onCopy,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    return SafeArea(
      child: Container(
        margin: EdgeInsets.all(12.w),
        padding: EdgeInsets.all(20.w),
        decoration: BoxDecoration(
          color: theme.surface,
          borderRadius: BorderRadius.circular(24.r),
          border: Border.all(color: theme.border),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.15),
              blurRadius: 24,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: theme.accentGold.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Icon(
                    isUrl ? Icons.link_rounded : Icons.qr_code_rounded,
                    color: theme.accentGold,
                    size: 20,
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Text(
                    isUrl ? "Link detected" : "Code scanned",
                    style: TextStyle(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w700,
                      color: theme.textMain,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 14.h),
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(14.w),
              decoration: BoxDecoration(
                color: theme.surfaceAlt,
                borderRadius: BorderRadius.circular(14.r),
              ),
              child: Text(
                value,
                style: TextStyle(fontSize: 13.sp, color: theme.textMain, height: 1.5),
              ),
            ),
            SizedBox(height: 18.h),
            Row(
              children: [
                if (onOpen != null) ...[
                  Expanded(
                    child: _SheetButton(
                      label: "Open Link",
                      icon: Icons.open_in_new_rounded,
                      filled: true,
                      onTap: onOpen!,
                    ),
                  ),
                  SizedBox(width: 10.w),
                ],
                Expanded(
                  child: _SheetButton(
                    label: "Copy",
                    icon: Icons.copy_rounded,
                    filled: onOpen == null,
                    onTap: onCopy,
                  ),
                ),
              ],
            ),
            SizedBox(height: 10.h),
            Center(
              child: TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text(
                  "Scan Again",
                  style: TextStyle(color: theme.textSecondary, fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SheetButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool filled;
  final VoidCallback onTap;

  const _SheetButton({
    required this.label,
    required this.icon,
    required this.filled,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 13.h),
        decoration: BoxDecoration(
          gradient: filled ? theme.navyGradient : null,
          color: filled ? null : theme.surfaceAlt,
          borderRadius: BorderRadius.circular(12.r),
          border: filled ? null : Border.all(color: theme.border),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 16, color: filled ? Colors.white : theme.textMain),
            SizedBox(width: 6.w),
            Text(
              label,
              style: TextStyle(
                color: filled ? Colors.white : theme.textMain,
                fontWeight: FontWeight.w700,
                fontSize: 13.sp,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── CAMERA ERROR STATE ───────────────────────────────────────────────────
class _ScannerError extends StatelessWidget {
  final MobileScannerException error;
  const _ScannerError({required this.error});

  @override
  Widget build(BuildContext context) {
    final message = error.errorCode == MobileScannerErrorCode.permissionDenied
        ? "Camera permission is required to scan codes.\nEnable it from app settings."
        : "Could not start the camera.\n${error.errorDetails?.message ?? ''}";

    return ColoredBox(
      color: Colors.black,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.camera_alt_outlined, color: Colors.white54, size: 48),
              const SizedBox(height: 12),
              Text(
                message,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white70, fontSize: 13),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
