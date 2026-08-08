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
    return GestureDetector(
      onTap: () {
        print("Upload Box Clicked");
        onTap();
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: EdgeInsets.all(18.w),
        decoration: BoxDecoration(
          color: theme.surface,
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(color: theme.border),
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

              CircleAvatar(
                radius: 30.r,
                backgroundColor: theme.accentGold.withOpacity(.15),
                child: Icon(
                  icon,
                  color: theme.primary,
                  size: 30.sp,
                ),
              ),

              SizedBox(height: 16.h),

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
            ]
          ],
        ),
      ),
    );
  }
}