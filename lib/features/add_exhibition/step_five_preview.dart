import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/theme/app_colors.dart';
import 'add_exhibition_viewmodel.dart';

class StepFivePreview extends ConsumerWidget {
  const StepFivePreview({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final state = ref.watch(addExhibitionViewModelProvider);

    final exhibition = state.exhibition;

    final theme = context.appTheme;

    return SingleChildScrollView(

      child: Column(

        crossAxisAlignment: CrossAxisAlignment.start,

        children: [

          Text(
            "Preview",
            style: TextStyle(
              fontSize: 24.sp,
              fontWeight: FontWeight.bold,
              color: theme.primary,
            ),
          ),

          SizedBox(height: 8.h),

          Text(
            "Please verify all details before submitting.",
            style: TextStyle(
              color: theme.textSecondary,
            ),
          ),

          SizedBox(height: 25.h),

          if (exhibition.exhibitionImage != null)

            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.file(
                exhibition.exhibitionImage!,
                height: 180.h,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),

          SizedBox(height: 20.h),

          _PreviewTile(
            "Exhibition Name",
            exhibition.exhibitionName,
          ),

          _PreviewTile(
            "Category",
            exhibition.category,
          ),

          _PreviewTile(
            "Venue",
            exhibition.venue,
          ),

          _PreviewTile(
            "Address",
            exhibition.exhibitionAddress,
          ),

          _PreviewTile(
            "Country",
            exhibition.country,
          ),

          _PreviewTile(
            "State",
            exhibition.state,
          ),

          _PreviewTile(
            "City",
            exhibition.city,
          ),

          _PreviewTile(
            "Email",
            exhibition.email,
          ),

          _PreviewTile(
            "Start Date",
            exhibition.startingDate?.toString() ?? "",
          ),

          _PreviewTile(
            "End Date",
            exhibition.endingDate?.toString() ?? "",
          ),

          _PreviewTile(
            "About Exhibition",
            exhibition.aboutExhibition,
          ),

          _PreviewTile(
            "Speakers",
            exhibition.speakers,
          ),

          _PreviewTile(
            "Session",
            exhibition.session,
          ),

          _PreviewTile(
            "Sponsor",
            exhibition.sponsor,
          ),

          _PreviewTile(
            "Privacy Policy",
            exhibition.privacyPolicy,
          ),

          _PreviewTile(
            "Partners",
            exhibition.partners,
          ),

          _PreviewTile(
            "Terms of Service",
            exhibition.termsOfService,
          ),

          _PreviewTile(
            "About Organiser",
            exhibition.aboutOrganiser,
          ),

          _PreviewTile(
            "Why Exhibit",
            exhibition.whyExhibit,
          ),

          _PreviewTile(
            "Why Visit",
            exhibition.whyVisit,
          ),

          SizedBox(height: 15.h),

          if (exhibition.layout != null)

            Card(
              color: theme.surface,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: BorderSide(color: theme.border),
              ),
              child: ListTile(
                leading: Icon(Icons.picture_as_pdf, color: theme.accent),
                title: Text("Layout Uploaded", style: TextStyle(color: theme.textMain)),
                subtitle: Text(
                  exhibition.layout!.path.split("/").last,
                  style: TextStyle(color: theme.textSecondary),
                ),
              ),
            ),

          SizedBox(height: 10.h),

          if (exhibition.exhibitionBrochure != null)

            Card(
              color: theme.surface,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: BorderSide(color: theme.border),
              ),
              child: ListTile(
                leading: Icon(Icons.picture_as_pdf, color: theme.accent),
                title: Text("Brochure Uploaded", style: TextStyle(color: theme.textMain)),
                subtitle: Text(
                  exhibition.exhibitionBrochure!.path.split("/").last,
                  style: TextStyle(color: theme.textSecondary),
                ),
              ),
            ),

          SizedBox(height: 50.h),
        ],
      ),
    );
  }
}

class _PreviewTile extends StatelessWidget {

  final String title;

  final String? value;

  const _PreviewTile(
      this.title,
      this.value,
      );

  @override
  Widget build(BuildContext context) {

    final theme = context.appTheme;

    return Card(

      color: theme.surface,

      margin: const EdgeInsets.only(bottom: 12),

      elevation: 0,

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: theme.border,
        ),
      ),

      child: ListTile(

        title: Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: theme.textMain,
          ),
        ),

        subtitle: Text(
          value?.isNotEmpty == true
              ? value!
              : "-",
          style: TextStyle(color: theme.textSecondary),
        ),

      ),

    );

  }

}