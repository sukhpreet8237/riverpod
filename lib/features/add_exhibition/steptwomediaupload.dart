import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/theme/app_colors.dart';
import 'add_exhibition_viewmodel.dart';
import 'upload_box.dart';

class StepTwoMediaUpload extends ConsumerWidget {
  const StepTwoMediaUpload({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(addExhibitionViewModelProvider);

    final vm = ref.read(addExhibitionViewModelProvider.notifier);
    final theme = context.appTheme;

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Text(
            "Upload Media",
            style: TextStyle(
              fontSize: 24.sp,
              fontWeight: FontWeight.bold,
              color: theme.primary,
            ),
          ),

          SizedBox(height: 8.h),

          Text(
            "Upload all required exhibition files.",
            style: TextStyle(
              color: theme.textSecondary,
            ),
          ),

          SizedBox(height: 25.h),

          UploadBox(
            title: "Exhibition Image",
            subtitle: "PNG or JPG",
            icon: Icons.image_outlined,
            file: state.exhibition.exhibitionImage,
            fileUrl: state.exhibition.exhibitionImageUrl,
            onTap: () {
              vm.pickExhibitionImage();
            },
          ),

          SizedBox(height: 20.h),

          UploadBox(
            title: "Layout",
            subtitle: "PDF or Image",
            icon: Icons.map_outlined,
              file: state.exhibition.layout,
              fileUrl: state.exhibition.layoutUrl,
            onTap: () {
              vm.pickLayout();
            },
          ),

          SizedBox(height: 20.h),

          UploadBox(
            title: "Brochure",
            subtitle: "PDF",
            icon: Icons.picture_as_pdf_outlined,
            file: state.exhibition.exhibitionBrochure,
            fileUrl: state.exhibition.brochureUrl,
            onTap: () {
              vm.pickBrochure();
            },
          ),

          SizedBox(height: 40.h),
        ],
      ),
    );
  }
}