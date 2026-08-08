// import 'package:flutter/material.dart';
// import 'package:riverpod_sm_practise/features/auth/model/exhibition_model.dart';
//
// class MyExhibitionCard extends StatelessWidget {
//
//   final Exhibition event;
//
//   const MyExhibitionCard({
//     super.key,
//     required this.event,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//
//     return Card(
//
//       child: Padding(
//
//         padding: const EdgeInsets.all(15),
//
//         child: Column(
//
//           crossAxisAlignment: CrossAxisAlignment.start,
//
//           children: [
//
//             Text(
//               event.exhibitionName ?? "",
//               style: const TextStyle(
//                 fontSize: 18,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//
//             const SizedBox(height: 10),
//
//             Text(
//               event.category ?? "",
//             ),
//
//             const SizedBox(height: 10),
//
//             Text(
//               event.exhibitionAddress ?? "",
//             ),
//
//           ],
//         ),
//       ),
//     );
//   }
// }





import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:riverpod_sm_practise/core/theme/app_colors.dart';
import 'package:riverpod_sm_practise/features/auth/model/exhibition_model.dart';

class MyExhibitionCard extends StatelessWidget {
  final VoidCallback? onTap;
  final VoidCallback? onEdit;
  final VoidCallback? onPreview;
  final VoidCallback? onDelete;
  final Exhibition exhibition;


  const MyExhibitionCard({
    super.key,
    required this.exhibition,
    this.onTap,
    this.onEdit,
    this.onPreview,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final imageUrl = exhibition.exhibitionUrl ?? "";
    final theme = context.appTheme;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.symmetric(
          horizontal: 16.w,
          vertical: 10.h,
        ),
        decoration: BoxDecoration(
          color: theme.cardBg,
          borderRadius: BorderRadius.circular(22.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(.10),
              blurRadius: 30,
              spreadRadius: 2,
              offset: Offset(0,15),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [


            Container(
              height: 5.h,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    theme.accent,
                    theme.accentGold,
                  ],
                ),
              ),
            ),

            //--------------------------------------------------------
            // HERO IMAGE
            //--------------------------------------------------------

            ClipRRect(
              borderRadius: BorderRadius.vertical(
                top: Radius.circular(22.r),
              ),
              child: Stack(
                children: [

                  //--------------------------------------------------
                  // IMAGE
                  //--------------------------------------------------

                  SizedBox(
                    height: 270.h,
                    width: double.infinity,
                    child: imageUrl.isNotEmpty
                        ? Hero(
                      tag: exhibition.id ?? "",
                      child: Image.network(
                        imageUrl,
                        fit: BoxFit.cover,
                        width: double.infinity,
                      ),
                    )
                        : _placeholder(theme),
                  ),

                  //--------------------------------------------------
                  // GRADIENT
                  //--------------------------------------------------

                  Positioned.fill(
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            Colors.black.withOpacity(.15),
                            Colors.black.withOpacity(.55),
                            Colors.black.withOpacity(.95),
                          ],
                        ),
                      ),
                    ),
                  ),

                  //--------------------------------------------------
                  // STATUS BADGE
                  //--------------------------------------------------

                  Positioned(
                    top: 14.h,
                    left: 14.w,
                    child: _statusBadge(),
                  ),

                  //--------------------------------------------------
                  // TITLE
                  //--------------------------------------------------

                  Positioned(
                    left: 18.w,
                    right: 18.w,
                    bottom: 18.h,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        Text(
                          exhibition.exhibitionName ?? "",
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 18.sp,
                            height: 1.3,
                          ),
                        ),

                        SizedBox(height: 8.h),

                        Row(
                          children: [

                            const Icon(
                              Icons.location_on,
                              color: Colors.white70,
                              size: 16,
                            ),

                            SizedBox(width: 4.w),

                            Expanded(
                              child: Text(
                                exhibition.venue ?? "",
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 12.sp,
                                ),
                              ),
                            ),

                          ],
                        ),

                      ],
                    ),
                  ),
                ],
              ),
            ),

            //--------------------------------------------------------
            // CONTENT
            //--------------------------------------------------------

            Padding(
              padding: EdgeInsets.all(16.w),
              child: Column(
                children: [

                  //--------------------------------------------------
                  // DATE
                  //--------------------------------------------------

                  Row(
                    children: [

                      Icon(
                        Icons.calendar_today,
                        color: theme.accentGold,
                        size: 18.sp,
                      ),

                      SizedBox(width: 8.w),

                      Expanded(
                        child: Text(
                          "${DateFormat('dd MMM yyyy').format(exhibition.startingDate)}"
                              "  -  "
                              "${DateFormat('dd MMM yyyy').format(exhibition.endingDate)}",
                          style: TextStyle(
                            fontSize: 13.sp,
                            fontWeight: FontWeight.w600,
                            color: theme.textMain,
                          ),
                        ),
                      ),

                    ],
                  ),

                  SizedBox(height: 14.h),

                  //--------------------------------------------------
                  // ADDRESS
                  //--------------------------------------------------

                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      Icon(
                        Icons.location_city,
                        color: theme.accent,
                        size: 18.sp,
                      ),

                      SizedBox(width: 8.w),

                      Expanded(
                        child: Text(
                          exhibition.exhibitionAddress ?? "",
                          style: TextStyle(
                            fontSize: 13.sp,
                            color: theme.textSecondary,
                            height: 1.5,
                          ),
                        ),
                      ),

                    ],
                  ),

                  SizedBox(height: 18.h),

                  //--------------------------------------------------
                  // CATEGORY CHIP
                  //--------------------------------------------------

                  Align(
                    alignment: Alignment.centerLeft,
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 14.w,
                        vertical: 7.h,
                      ),
                      decoration: BoxDecoration(
                        color: theme.accentGold.withOpacity(.12),
                        borderRadius:
                        BorderRadius.circular(30.r),
                      ),
                      child: Text(
                        exhibition.category ?? "",
                        style: TextStyle(
                          color: theme.accentGold,
                          fontWeight: FontWeight.w700,
                          fontSize: 11.sp,
                        ),
                      ),
                    ),
                  ),


                  SizedBox(height: 20.h),

                  const Divider(height: 1),

                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 8.w,
                      vertical: 8.h,
                    ),
                    child: Row(
                      children: [

                        Expanded(
                          child: _ActionButton(
                            icon: Icons.edit_rounded,
                            title: "Edit",
                            color: Colors.blue,
                            onTap: onEdit,
                          ),
                        ),

                        SizedBox(width: 8.w),

                        Expanded(
                          child: _ActionButton(
                            icon: Icons.visibility_rounded,
                            title: "Preview",
                            color: Colors.green,
                            onTap: onPreview,
                          ),
                        ),

                        SizedBox(width: 8.w),

                        Expanded(
                          child: _ActionButton(
                            icon: Icons.delete_outline,
                            title: "Delete",
                            color: Colors.red,
                            onTap: onDelete,
                          ),
                        ),

                      ],
                    ),
                  ),

                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  //------------------------------------------------------------
  // STATUS BADGE
  //------------------------------------------------------------

  Widget _statusBadge() {
    final now = DateTime.now();

    String text;
    Color color;

    if (now.isBefore(exhibition.startingDate)) {
      text = "UPCOMING";
      color = Colors.orange;
    } else if (now.isAfter(exhibition.endingDate)) {
      text = "ENDED";
      color = Colors.grey;
    } else {
      text = "LIVE";
      color = Colors.green;
    }

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (text == "LIVE")
            Container(
              width: 8,
              height: 8,
              margin: const EdgeInsets.only(right: 6),
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
            ),
          Text(
            text,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 10,
              fontWeight: FontWeight.bold,
              letterSpacing: 1,
            ),
          ),
        ],
      ),
    );
  }

  //------------------------------------------------------------
  // PLACEHOLDER
  //------------------------------------------------------------

  Widget _placeholder(AppTheme theme) {

    return Container(
      color: theme.primary,
      child: Center(
        child: Icon(
          Icons.image,
          color: Colors.white,
          size: 60.sp,
        ),
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {

  final IconData icon;
  final String title;
  final Color color;
  final VoidCallback? onTap;

  const _ActionButton({
    required this.icon,
    required this.title,
    required this.color,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {

    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: onTap,
      child: Ink(
        padding: const EdgeInsets.symmetric(
          vertical: 12,
        ),
        decoration: BoxDecoration(
          color: color.withOpacity(.08),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: color.withOpacity(.25),
          ),
        ),
        child: Column(
          children: [

            Icon(
              icon,
              color: color,
              size: 22,
            ),

            const SizedBox(height: 6),

            Text(
              title,
              style: TextStyle(
                color: color,
                fontWeight: FontWeight.w700,
                fontSize: 12,
              ),
            ),

          ],
        ),
      ),
    );
  }
}