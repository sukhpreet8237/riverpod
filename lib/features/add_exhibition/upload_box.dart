import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/theme/app_colors.dart';

class UploadBox extends StatelessWidget {
  final String title;
  final String subtitle;
  //final File? file;
  final File? file;
  final String? fileUrl;
 // final String? imageUrl;
  final IconData icon;
  final VoidCallback onTap;

  const UploadBox({
    super.key,
    required this.title,
    required this.subtitle,
    required this.file,
    this.fileUrl,
    required this.icon,
    required this.onTap,
  });

  bool get isImage {
    if (file == null) return false;

    final path = file!.path.toLowerCase();

    return path.endsWith(".png") ||
        path.endsWith(".jpg") ||
        path.endsWith(".jpeg");
  }

  bool _isPdf(String path) {
    return path.toLowerCase().endsWith(".pdf");
  }


  bool _isImage(String path) {
    final lower = path.toLowerCase();

    return lower.endsWith(".jpg") ||
        lower.endsWith(".jpeg") ||
        lower.endsWith(".png") ||
        lower.endsWith(".webp");
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    final hasFile = file != null || (fileUrl != null && fileUrl!.isNotEmpty);

    return GestureDetector(
      onTap: onTap,
      child: Stack(
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            padding: EdgeInsets.all(18.w),
            decoration: BoxDecoration(
              color: theme.surface,
              borderRadius: BorderRadius.circular(20.r),
              border: Border.all(
                color: hasFile
                    ? theme.border
                    : theme.accentGold.withOpacity(.35),
                width: hasFile ? 1 : 1.4,
              ),
              boxShadow: [
                BoxShadow(
                  color: theme.primary.withOpacity(.05),
                  blurRadius: 12,
                ),
              ],
            ),
            child: Column(
              children: [
                if (file != null) ...[
                  if (isImage)
                    ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.file(
                        file!,
                        height: 170.h,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    )
                  else
                    Icon(
                      Icons.picture_as_pdf_rounded,
                      color: Colors.red,
                      size: 70.sp,
                    ),

                  SizedBox(height: 12.h),

                  Text(
                    file!.path.split('/').last,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    style: TextStyle(color: theme.textMain),
                  ),

                ] else if (fileUrl != null && fileUrl!.isNotEmpty) ...[

                  if (_isPdf(fileUrl!))
                    Column(
                      children: [
                        Icon(
                          Icons.picture_as_pdf,
                          color: Colors.red,
                          size: 70.sp,
                        ),
                        SizedBox(height: 10.h),
                        Text(
                          "PDF File",
                          style: TextStyle(fontWeight: FontWeight.bold, color: theme.textMain),
                        ),
                      ],
                    )
                  else
                    ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.network(
                        fileUrl!,
                        height: 170.h,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) {
                          return Icon(
                            Icons.insert_drive_file,
                            size: 70.sp,
                            color: theme.textSecondary,
                          );
                        },
                      ),
                    )

                ] else ...[

                  Container(
                    width: 72.r,
                    height: 72.r,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(
                        colors: [
                          theme.accentGold.withOpacity(.18),
                          Colors.transparent,
                        ],
                      ),
                    ),
                    child: Center(
                      child: CircleAvatar(
                        radius: 26.r,
                        backgroundColor: theme.accentGold.withOpacity(.15),
                        child: Icon(
                          icon,
                          color: theme.primaryAccent,
                          size: 26.sp,
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: 14.h),

                  Text(
                    title,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16.sp,
                      color: theme.textMain,
                    ),
                  ),

                  SizedBox(height: 6.h),

                  Text(
                    subtitle,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: theme.textSecondary,
                    ),
                  ),

                  SizedBox(height: 10.h),

                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                    decoration: BoxDecoration(
                      color: theme.accentGold.withOpacity(.12),
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.file_upload_outlined, size: 13, color: theme.accentGold),
                        SizedBox(width: 5.w),
                        Text(
                          "Tap to upload",
                          style: TextStyle(
                            fontSize: 11.sp,
                            fontWeight: FontWeight.w700,
                            color: theme.accentGold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ]
              ],
            ),
          ),

          if (hasFile)
            Positioned(
              top: 10.h,
              right: 10.w,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
                decoration: BoxDecoration(
                  color: theme.primary,
                  borderRadius: BorderRadius.circular(20.r),
                  boxShadow: [
                    BoxShadow(
                      color: theme.primary.withOpacity(.30),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.refresh_rounded, size: 12, color: Colors.white),
                    SizedBox(width: 4.w),
                    Text(
                      "Change",
                      style: TextStyle(
                        fontSize: 10.5.sp,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}