import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/premium_detail_widgets.dart';
import 'add_exhibition_viewmodel.dart';

class StepFivePreview extends ConsumerWidget {
  const StepFivePreview({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final state = ref.watch(addExhibitionViewModelProvider);

    final exhibition = state.exhibition;

    final theme = context.appTheme;

    String show(String? value) => (value?.isNotEmpty == true) ? value! : "-";

    return SingleChildScrollView(

      child: Column(

        crossAxisAlignment: CrossAxisAlignment.start,

        children: [

          Text(
            "Preview",
            style: TextStyle(
              fontSize: 24.sp,
              fontWeight: FontWeight.bold,
              color: theme.primaryAccent,
            ),
          ),

          SizedBox(height: 8.h),

          Text(
            "Please verify all details before submitting.",
            style: TextStyle(
              color: theme.textSecondary,
            ),
          ),

          SizedBox(height: 22.h),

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

          SizedBox(height: 22.h),

          const PremiumSectionHeader(
            icon: Icons.info_outline_rounded,
            title: "Overview",
          ),

          SizedBox(height: 12.h),

          PremiumInfoCard(
            accentColor: theme.accent,
            icon: Icons.business_center_outlined,
            title: "Exhibition Name",
            value: show(exhibition.exhibitionName),
          ),

          PremiumInfoCard(
            accentColor: theme.accent,
            icon: Icons.category_outlined,
            title: "Category",
            value: show(exhibition.category),
          ),

          PremiumInfoCard(
            accentColor: theme.accent,
            icon: Icons.location_on_outlined,
            title: "Venue",
            value: show(exhibition.venue),
          ),

          PremiumInfoCard(
            accentColor: theme.accent,
            icon: Icons.home_work_outlined,
            title: "Address",
            value: show(exhibition.exhibitionAddress),
          ),

          SizedBox(height: 22.h),

          const PremiumSectionHeader(
            icon: Icons.location_city_rounded,
            title: "Location",
          ),

          SizedBox(height: 12.h),

          PremiumInfoCard(
            accentColor: theme.sage,
            icon: Icons.public_outlined,
            title: "Country",
            value: show(exhibition.country),
          ),

          PremiumInfoCard(
            accentColor: theme.sage,
            icon: Icons.map_outlined,
            title: "State",
            value: show(exhibition.state),
          ),

          PremiumInfoCard(
            accentColor: theme.sage,
            icon: Icons.location_city_outlined,
            title: "City",
            value: show(exhibition.city),
          ),

          SizedBox(height: 22.h),

          const PremiumSectionHeader(
            icon: Icons.event_available_rounded,
            title: "Schedule & Contact",
          ),

          SizedBox(height: 12.h),

          PremiumInfoCard(
            accentColor: theme.accentGold,
            icon: Icons.calendar_today_outlined,
            title: "Start Date",
            value: show(exhibition.startingDate?.toString()),
          ),

          PremiumInfoCard(
            accentColor: theme.accentGold,
            icon: Icons.event_busy_outlined,
            title: "End Date",
            value: show(exhibition.endingDate?.toString()),
          ),

          PremiumInfoCard(
            accentColor: theme.accentGold,
            icon: Icons.email_outlined,
            title: "Email",
            value: show(exhibition.email),
          ),

          SizedBox(height: 22.h),

          const PremiumSectionHeader(
            icon: Icons.article_rounded,
            title: "Content",
          ),

          SizedBox(height: 12.h),

          _TextBlock(
            icon: Icons.description_outlined,
            title: "About Exhibition",
            value: show(exhibition.aboutExhibition),
          ),

          _TextBlock(
            icon: Icons.record_voice_over_outlined,
            title: "Speakers",
            value: show(exhibition.speakers),
          ),

          _TextBlock(
            icon: Icons.groups_outlined,
            title: "Session",
            value: show(exhibition.session),
          ),

          _TextBlock(
            icon: Icons.handshake_outlined,
            title: "Sponsor",
            value: show(exhibition.sponsor),
          ),

          _TextBlock(
            icon: Icons.people_outline,
            title: "Partners",
            value: show(exhibition.partners),
          ),

          _TextBlock(
            icon: Icons.privacy_tip_outlined,
            title: "Privacy Policy",
            value: show(exhibition.privacyPolicy),
          ),

          _TextBlock(
            icon: Icons.gavel_outlined,
            title: "Terms of Service",
            value: show(exhibition.termsOfService),
          ),

          _TextBlock(
            icon: Icons.business_outlined,
            title: "About Organiser",
            value: show(exhibition.aboutOrganiser),
          ),

          _TextBlock(
            icon: Icons.workspace_premium_outlined,
            title: "Why Exhibit",
            value: show(exhibition.whyExhibit),
          ),

          _TextBlock(
            icon: Icons.travel_explore_outlined,
            title: "Why Visit",
            value: show(exhibition.whyVisit),
          ),

          if (exhibition.layout != null || exhibition.exhibitionBrochure != null) ...[

            SizedBox(height: 22.h),

            const PremiumSectionHeader(
              icon: Icons.perm_media_rounded,
              title: "Attached Files",
            ),

            SizedBox(height: 12.h),
          ],

          if (exhibition.layout != null)

            PremiumInfoCard(
              accentColor: theme.accent,
              icon: Icons.picture_as_pdf_outlined,
              title: "Layout Uploaded",
              value: exhibition.layout!.path.split("/").last,
            ),

          if (exhibition.exhibitionBrochure != null)

            PremiumInfoCard(
              accentColor: theme.accent,
              icon: Icons.picture_as_pdf_outlined,
              title: "Brochure Uploaded",
              value: exhibition.exhibitionBrochure!.path.split("/").last,
            ),

          SizedBox(height: 50.h),
        ],
      ),
    );
  }
}

/// Long-form preview block — icon + title + gold underline, full text below.
/// Mirrors the `_SectionBlock` pattern used in exhibition_detail_screen.dart.
class _TextBlock extends StatelessWidget {

  final IconData icon;

  final String title;

  final String value;

  const _TextBlock({
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {

    final theme = context.appTheme;

    return Container(
      margin: EdgeInsets.only(bottom: 14.h),
      padding: EdgeInsets.all(14.w),
      decoration: BoxDecoration(
        color: theme.cardBg,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(color: theme.border, width: 1),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10, offset: const Offset(0, 3)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  color: theme.accentGold.withOpacity(.12),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Icon(icon, size: 14, color: theme.accentGold),
              ),
              SizedBox(width: 8.w),
              Text(
                title,
                style: TextStyle(
                  fontSize: 12.5.sp,
                  fontWeight: FontWeight.w700,
                  color: theme.textMain,
                ),
              ),
            ],
          ),
          SizedBox(height: 10.h),
          Text(
            value,
            style: TextStyle(
              fontSize: 12.5.sp,
              height: 1.6,
              color: theme.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
