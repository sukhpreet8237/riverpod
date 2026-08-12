// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:riverpod_sm_practise/core/network/image_builder.dart';
// import '../../features/auth/model/exhibition_model.dart';
// import '../../features/auth/presentation/all_companies_screen.dart';
// import '../theme/app_colors.dart';
//
// class ExhibitionSideMenu extends StatelessWidget {
//   final Exhibition exhibition;
//
//   const ExhibitionSideMenu({super.key, required this.exhibition});
//
//   @override
//   Widget build(BuildContext context) {
//     return Drawer(
//       backgroundColor: Colors.white,
//       child: Column(
//         children: [
//
//
//           _header(),
//
//           Expanded(
//             child: ListView(
//               padding: EdgeInsets.zero,
//               children: [
//                 _section("Exhibition"),
//                 _item(context, Icons.info, "About Organiser",
//                     exhibition.aboutOrganiser),
//                 _item(context, Icons.location_on, "Venue",
//                     "${exhibition.venue}\n${exhibition.exhibitionAddress}"),
//                 _imageItem(context, Icons.map, "Layout / Floor Plan",
//                     exhibition.layoutUrl),
//
//                 _divider(),
//
//                 _section("Exhibitors"),
//                 _navigateItem(
//                   context,
//                   Icons.business,
//                   "Exhibitor List",
//                       () {
//                     Navigator.pop(context);
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                         builder: (_) => AllCompaniesScreen(
//                           exhibitionId: exhibition.id,
//                         )  ,
//                       ),
//                     );
//                   },
//                 ),
//
//                 _divider(),
//
//                 _section("Event Info"),
//                 _item(context, Icons.category, "Product Category", exhibition.category),
//                 _item(context, Icons.mic, "Speakers", exhibition.speakers),
//                 _item(context, Icons.schedule, "Sessions", exhibition.session),
//                 _item(context, Icons.handshake, "Sponsor", exhibition.sponsor),
//                 _item(context, Icons.group, "Partners", exhibition.partners),
//
//                 _divider(),
//
//                 _section("Legal"),
//                 _item(context, Icons.privacy_tip, "Privacy Policy",
//                     exhibition.privacyPolicy),
//                 _item(context, Icons.description, "Terms of Services",
//                     exhibition.termsOfService),
//                 _item(context, Icons.support_agent, "Support",
//                     exhibition.support),
//
//                 _divider(),
//
//                 _item(
//                   context,
//                   Icons.apps,
//                   "About App",
//                   "This app helps users explore exhibitions and exhibitors easily.",
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   // ================= UI PARTS =================
//
//   Widget _header() {
//     return Container(
//       height: 200,
//       padding: const EdgeInsets.fromLTRB(16, 50, 16, 16),
//       decoration: BoxDecoration(
//         gradient: LinearGradient(
//           colors: [AppColors.primary, AppColors.secondary],
//         ),
//       ),
//       alignment: Alignment.bottomLeft,
//       child: Text(
//         exhibition.exhibitionName,
//         style: const TextStyle(
//           color: Colors.white,
//           fontSize: 20,
//           fontWeight: FontWeight.bold,
//         ),
//       ),
//     );
//   }
//
//   Widget _section(String title) {
//     return Padding(
//       padding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
//       child: Text(
//         title.toUpperCase(),
//         style: const TextStyle(
//           fontSize: 12,
//           fontWeight: FontWeight.bold,
//           color: AppColors.textLight,
//         ),
//       ),
//     );
//   }
//
//   Widget _divider() => const Divider(height: 24);
//
//   Widget _item(
//       BuildContext context, IconData icon, String title, String? value) {
//     return ListTile(
//       leading: Icon(icon, color: AppColors.primary),
//       title: Text(title),
//       onTap: () {
//         Navigator.pop(context);
//         Navigator.push(
//           context,
//           MaterialPageRoute(
//             builder: (_) =>
//                 SideMenuDetailScreen(title: title, content: value ?? "N/A"),
//           ),
//         );
//       },
//     );
//   }
//
//   Widget _imageItem(
//       BuildContext context, IconData icon, String title, String? imageUrl) {
//     return ListTile(
//       leading: Icon(icon, color: AppColors.primary),
//       title: Text(title),
//       onTap: () {
//         Navigator.pop(context);
//         Navigator.push(
//           context,
//           MaterialPageRoute(
//             builder: (_) =>
//                 SideMenuDetailScreen(title: title, imageUrl: imageUrl),
//           ),
//         );
//       },
//     );
//   }
//
//   Widget _navigateItem(BuildContext context, IconData icon, String title,
//       VoidCallback onTap) {
//     return ListTile(
//       leading: Icon(icon, color: AppColors.secondary),
//       title: Text(title),
//       trailing: const Icon(Icons.arrow_forward_ios, size: 16),
//       onTap: onTap,
//     );
//   }
// }
//
// class SideMenuDetailScreen extends StatefulWidget {
//   final String title;
//   final String? content;
//   final String? imageUrl;
//
//   const SideMenuDetailScreen({
//     super.key,
//     required this.title,
//     this.content,
//     this.imageUrl,
//   });
//
//   @override
//   State<SideMenuDetailScreen> createState() => _SideMenuDetailScreenState();
// }
//
// class _SideMenuDetailScreenState extends State<SideMenuDetailScreen> {
//   final TransformationController _controller = TransformationController();
//
//   bool get isLayout =>
//       widget.title.toLowerCase().contains("layout") ||
//           widget.title.toLowerCase().contains("floor");
//
//
//
//
//   IconData _getIcon() {
//     final title = widget.title.toLowerCase();
//
//     if (title.contains("venue")) {
//       return Icons.location_on_rounded;
//     }
//
//     if (title.contains("speaker")) {
//       return Icons.mic_rounded;
//     }
//
//     if (title.contains("session")) {
//       return Icons.schedule_rounded;
//     }
//
//     if (title.contains("partner")) {
//       return Icons.handshake_rounded;
//     }
//
//     if (title.contains("support")) {
//       return Icons.support_agent_rounded;
//     }
//
//     if (title.contains("privacy")) {
//       return Icons.privacy_tip_rounded;
//     }
//
//     if (title.contains("sponsor")) {
//       return Icons.workspace_premium_rounded;
//     }
//
//     return Icons.info_rounded;
//   }
//
//   void _zoom(double scale) {
//     final matrix = _controller.value.clone();
//     matrix.scale(scale);
//     _controller.value = matrix;
//   }
//
//   void _zoomIn() => _zoom(1.2);
//   void _zoomOut() => _zoom(0.8);
//
//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.grey.shade100,
//       appBar: AppBar(
//         title: Text(widget.title),
//         backgroundColor: AppColors.primary,
//       ),
//       body: widget.imageUrl != null && isLayout
//           ? _halfScreenLayout()
//           : _textView(),
//     );
//   }
//
//   // ================= HALF SCREEN FLOOR PLAN =================
//
//   Widget _halfScreenLayout() {
//     return Column(
//       children: [
//         // ---------- IMAGE AREA (HALF SCREEN) ----------
//         SizedBox(
//           height: MediaQuery.of(context).size.height * 0.45,
//           child: Stack(
//             children: [
//               InteractiveViewer(
//                 transformationController: _controller,
//                 minScale: 1,
//                 maxScale: 5,
//                 panEnabled: true,
//                 scaleEnabled: true,
//                 child: Center(
//                   child: ApiImage(
//                     imageUrl: widget.imageUrl!,
//                     fit: BoxFit.contain,
//                   ),
//                 ),
//               ),
//
//               // ---------- ZOOM CONTROLS ----------
//               Positioned(
//                 right: 12,
//                 bottom: 12,
//                 child: Column(
//                   children: [
//                     _zoomButton(Icons.add, _zoomIn),
//                     const SizedBox(height: 8),
//                     _zoomButton(Icons.remove, _zoomOut),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//
//         // ---------- BOTTOM INFO ----------
//         Expanded(
//           child: Container(
//             padding: const EdgeInsets.all(16),
//             width: double.infinity,
//             decoration: const BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//             ),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: const [
//                 Row(
//                   children: [
//                     Icon(Icons.info_outline, color: AppColors.primary),
//                     SizedBox(width: 8),
//                     Text(
//                       "Layout Instructions",
//                       style: TextStyle(
//                         fontSize: 16,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ],
//                 ),
//                 SizedBox(height: 12),
//                 Text(
//                   "• Pinch to zoom\n"
//                       "• Drag to move the layout\n"
//                       "• Use + / − buttons for precise zooming\n"
//                       "• Refer stall numbers for easy navigation",
//                   style: TextStyle(fontSize: 14, height: 1.6),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ],
//     );
//   }
//
//   // ================= TEXT VIEW =================
//
//   Widget _textView() {
//     final content =
//     widget.content?.trim().isNotEmpty == true
//         ? widget.content!
//         : "No information available";
//
//     return TweenAnimationBuilder<double>(
//       duration: const Duration(milliseconds: 700),
//       tween: Tween(begin: 40, end: 0),
//       curve: Curves.easeOut,
//       builder: (_, value, child) {
//         return Transform.translate(
//           offset: Offset(0, value),
//           child: Opacity(
//             opacity: (40 - value) / 40,
//             child: child,
//           ),
//         );
//       },
//       child: SingleChildScrollView(
//         padding: EdgeInsets.all(20.w),
//         child: Column(
//           children: [
//
//             /// HERO CARD
//             Container(
//               width: double.infinity,
//               padding: EdgeInsets.all(24.w),
//               decoration: BoxDecoration(
//                 gradient: const LinearGradient(
//                   begin: Alignment.topLeft,
//                   end: Alignment.bottomRight,
//                   colors: [
//                     AppThemeColors.primary,
//                     AppThemeColors.primaryLight,
//                   ],
//                 ),
//                 borderRadius: BorderRadius.circular(36.r),
//                 boxShadow: [
//                   BoxShadow(
//                     color:
//                     AppThemeColors.primary.withOpacity(.18),
//                     blurRadius: 24,
//                     offset: const Offset(0, 10),
//                   ),
//                   BoxShadow(
//                     color:
//                     AppThemeColors.gold.withOpacity(.12),
//                     blurRadius: 40,
//                     spreadRadius: 2,
//                   ),
//                 ],
//               ),
//               child: Column(
//                 children: [
//
//                   /// APP LOGO
//                   Container(
//                     width: 82.w,
//                     height: 82.w,
//                     padding: EdgeInsets.all(16.w),
//                     decoration: BoxDecoration(
//                       shape: BoxShape.circle,
//                       color: Colors.white.withOpacity(.12),
//                       border: Border.all(
//                         color: Colors.white.withOpacity(.15),
//                       ),
//                     ),
//                     child: Image.asset(
//                       "assets/images/applogo.png",
//                       fit: BoxFit.contain,
//                     ),
//                   ),
//
//                   SizedBox(height: 20.h),
//
//                   /// ICON
//                   TweenAnimationBuilder<double>(
//                     duration:
//                     const Duration(seconds: 2),
//                     tween: Tween(begin: -8, end: 8),
//                     curve: Curves.easeInOut,
//                     builder: (_, value, child) {
//                       return Transform.translate(
//                         offset: Offset(0, value),
//                         child: child,
//                       );
//                     },
//                     child: Container(
//                       width: 70.w,
//                       height: 70.w,
//                       decoration: BoxDecoration(
//                         shape: BoxShape.circle,
//                         color:
//                         Colors.white.withOpacity(.12),
//                       ),
//                       child: Icon(
//                         _getIcon(),
//                         size: 34.sp,
//                         color:
//                         AppThemeColors.goldLight,
//                       ),
//                     ),
//                   ),
//
//                   SizedBox(height: 18.h),
//
//                   Text(
//                     widget.title.toUpperCase(),
//                     textAlign: TextAlign.center,
//                     style: TextStyle(
//                       color:
//                       AppThemeColors.goldLight,
//                       fontWeight: FontWeight.w700,
//                       letterSpacing: 1.4,
//                       fontSize: 11.sp,
//                     ),
//                   ),
//
//                   SizedBox(height: 12.h),
//
//                   Text(
//                     content,
//                     textAlign: TextAlign.center,
//                     style: TextStyle(
//                       fontSize: 18.sp,
//                       height: 1.7,
//                       fontWeight: FontWeight.w600,
//                       color: Colors.white,
//                     ),
//                   ),
//
//                   SizedBox(height: 18.h),
//
//                   Wrap(
//                     alignment: WrapAlignment.center,
//                     spacing: 8,
//                     runSpacing: 8,
//                     children: [
//
//                       _InfoChip(
//                         icon: Icons.verified,
//                         text: "Verified",
//                         color: AppThemeColors.sage,
//                       ),
//
//                       _InfoChip(
//                         icon: Icons.event,
//                         text: "Exhibition",
//                         color: AppThemeColors.gold,
//                       ),
//
//                       _InfoChip(
//                         icon: Icons.info,
//                         text: "Details",
//                         color: AppThemeColors.accent,
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//
//
//
//
//             SizedBox(height: 24.h),
//
//             /// DETAILS CARD
//             Container(
//               width: double.infinity,
//               padding: EdgeInsets.all(20.w),
//               decoration: BoxDecoration(
//                 color: AppThemeColors.card,
//                 borderRadius: BorderRadius.circular(24.r),
//                 border: Border.all(
//                   color: AppThemeColors.border,
//                 ),
//               ),
//               child: Column(
//                 crossAxisAlignment:
//                 CrossAxisAlignment.start,
//                 children: [
//
//                   Row(
//                     children: [
//
//                       Icon(
//                         Icons.info_outline,
//                         color:
//                         AppThemeColors.accent,
//                       ),
//
//                       SizedBox(width: 8.w),
//
//                       Text(
//                         "Additional Information",
//                         style: TextStyle(
//                           fontSize: 15.sp,
//                           fontWeight:
//                           FontWeight.w700,
//                           color: AppThemeColors
//                               .textPrimary,
//                         ),
//                       ),
//                     ],
//                   ),
//
//                   SizedBox(height: 14.h),
//
//                   Text(
//                     content,
//                     style: TextStyle(
//                       fontSize: 14.sp,
//                       height: 1.8,
//                       color: AppThemeColors
//                           .textSecondary,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   //
//   // Widget _textView() {
//   //   return SingleChildScrollView(
//   //     padding: const EdgeInsets.all(16),
//   //     child: Card(
//   //       elevation: 2,
//   //       shape: RoundedRectangleBorder(
//   //         borderRadius: BorderRadius.circular(14),
//   //       ),
//   //       child: Padding(
//   //         padding: const EdgeInsets.all(16),
//   //         child: Text(
//   //           widget.content ?? "No data available",
//   //           style: const TextStyle(
//   //             fontSize: 15,
//   //             height: 1.6,
//   //             color: Colors.black87,
//   //           ),
//   //         ),
//   //       ),
//   //     ),
//   //   );
//   // }
//
//
//
//
//   // ================= ZOOM BUTTON =================
//
//
//
//
//   Widget _zoomButton(IconData icon, VoidCallback onTap) {
//     return Material(
//       elevation: 4,
//       color: Colors.white,
//       shape: const CircleBorder(),
//       child: InkWell(
//         customBorder: const CircleBorder(),
//         onTap: onTap,
//         child: Padding(
//           padding: const EdgeInsets.all(10),
//           child: Icon(icon, color: AppColors.primary),
//         ),
//       ),
//     );
//   }
// }
//
//
// class _InfoChip extends StatelessWidget {
//   final IconData icon;
//   final String text;
//   final Color color;
//
//   const _InfoChip({
//     required this.icon,
//     required this.text,
//     required this.color,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: EdgeInsets.symmetric(
//         horizontal: 12.w,
//         vertical: 8.h,
//       ),
//       decoration: BoxDecoration(
//         color: color.withOpacity(.12),
//         borderRadius:
//         BorderRadius.circular(30.r),
//       ),
//       child: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//
//           Icon(
//             icon,
//             size: 14.sp,
//             color: color,
//           ),
//
//           SizedBox(width: 5.w),
//
//           Text(
//             text,
//             style: TextStyle(
//               color: color,
//               fontWeight: FontWeight.w600,
//               fontSize: 11.sp,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }







import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:riverpod_sm_practise/core/network/image_builder.dart';
import '../../features/auth/model/exhibition_model.dart';
import '../../features/auth/presentation/all_companies_screen.dart';
import '../theme/app_colors.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

class ExhibitionSideMenu extends StatelessWidget {
  final Exhibition exhibition;

  const ExhibitionSideMenu({super.key, required this.exhibition});

  bool _isPdf(String? url) {
    if (url == null) return false;
    return url.toLowerCase().endsWith(".pdf");
  }

  bool _isImage(String? url) {
    if (url == null) return false;

    final lower = url.toLowerCase();

    return lower.endsWith(".png") ||
        lower.endsWith(".jpg") ||
        lower.endsWith(".jpeg") ||
        lower.endsWith(".webp");
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    return Drawer(
      backgroundColor: theme.surface,
      child: Column(
        children: [
          _header(context),
          Expanded(
            child: ListView(
              padding: EdgeInsets.only(
                bottom: 16.h + MediaQuery.of(context).padding.bottom,
              ),
              children: [
                _section(context, "Exhibition"),
                Align(
                  alignment: Alignment.center,
                  child: _item(context, Icons.info, "About Organiser",
                      exhibition.aboutOrganiser),
                ),
                _item(context, Icons.location_on, "Venue",
                    "${exhibition.venue}\n${exhibition.exhibitionAddress}"),
                _imageItem(context, Icons.map, "Layout / Floor Plan",
                    exhibition.layoutUrl),

                _imageItem(context, Icons.map, "Exhibition Brochure",
                    exhibition.exhibitionBrochureUrl),
                _divider(),
                _section(context, "Exhibitors"),
                _navigateItem(
                  context,
                  Icons.business,
                  "Exhibitor List", () {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => AllCompaniesScreen(
                          exhibitionId: exhibition.id ?? "",
                        ),
                      ),
                    );
                  },
                ),

                _divider(),

                _section(context, "Event Info"),
                _item(context, Icons.category, "Product Category",
                    exhibition.category),
                _item(context, Icons.mic, "Speakers", exhibition.speakers),
                _item(context, Icons.schedule, "Sessions", exhibition.session),
                _item(context, Icons.handshake, "Sponsor", exhibition.sponsor),
                _item(context, Icons.group, "Partners", exhibition.partners),
                _item(context, Icons.storefront_outlined, "Why Exhibit", exhibition.whyExhibit,),
                _item(context, Icons.travel_explore_rounded, "Why Visit", exhibition.whyVisit,),
                _item(context, Icons.people_alt_outlined, "Visitor Profile", exhibition.visitor,),
                _item(context, Icons.business_center_outlined, "Exhibitor Profile", exhibition.exhibitorProfile,),

                _divider(),

                _section(context, "Legal"),
                _item(context, Icons.privacy_tip, "Privacy Policy",
                    exhibition.privacyPolicy),
                _item(context, Icons.description, "Terms of Services",
                    exhibition.termsOfService),
                _item(context, Icons.support_agent, "Support",
                    exhibition.support),

                _divider(),

                _item(
                  context,
                  Icons.apps,
                  "About App",
                  "This app helps users explore exhibitions and exhibitors easily.",
                ),
                SizedBox(height: 24.h),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _header(BuildContext context) {
    final theme = context.appTheme;
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            theme.primary,
            theme.primaryLight,
          ],
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(28),
          bottomRight: Radius.circular(28),
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            20.w,
            16.h,
            20.w,
            24.h,
          ),
          child: Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [

              Row(
                children: [

                  Container(
                    width: 56.w,
                    height: 56.w,
                    padding: EdgeInsets.all(10.w),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white.withOpacity(.12),
                      border: Border.all(
                        color: theme.accentGold,
                        width: 1.2,
                      ),
                    ),
                    child: Image.asset(
                      "assets/images/applogo.png",
                    ),
                  ),

                  SizedBox(width: 14.w),

                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,
                      children: [

                        Text(
                          exhibition.exhibitionName ?? "",
                          maxLines: 2,
                          overflow:
                          TextOverflow.ellipsis,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 17.sp,
                            fontWeight:
                            FontWeight.w700,
                          ),
                        ),

                        SizedBox(height: 4.h),

                        Text(
                          exhibition.venue ?? '',
                          maxLines: 1,
                          overflow:
                          TextOverflow.ellipsis,
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 11.sp,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              SizedBox(height: 18.h),

              Container(
                height: 1,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      theme.accentGold,
                      Colors.transparent,
                    ],
                  ),
                ),
              ),

              SizedBox(height: 12.h),

              Row(
                children: [

                  Icon(
                    Icons.event,
                    color: theme.accentGold,
                    size: 16.sp,
                  ),

                  SizedBox(width: 6.w),

                  Text(
                    "Exhibition Information",
                    style: TextStyle(
                      color:
                      theme.accentGoldLight,
                      fontSize: 12.sp,
                      fontWeight:
                      FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }



  // Widget _header() {
  //   return Container(
  //     height: 200,
  //     padding: const EdgeInsets.fromLTRB(16, 50, 16, 16),
  //     decoration: BoxDecoration(
  //       gradient: LinearGradient(
  //         colors: [AppColors.primary, AppColors.secondary],
  //       ),
  //     ),
  //     alignment: Alignment.bottomLeft,
  //     child: Text(
  //       exhibition.exhibitionName,
  //       style: const TextStyle(
  //         color: Colors.white,
  //         fontSize: 20,
  //         fontWeight: FontWeight.bold,
  //       ),
  //     ),
  //   );
  // }

  Widget _section(BuildContext context, String title) {
    final theme = context.appTheme;
    return Padding(
      padding: EdgeInsets.fromLTRB(
        14.w,
        18.h,
        14.w,
        10.h,
      ),
      child: Row(
        children: [

          Container(
            width: 18.w,
            height: 2.h,
            decoration: BoxDecoration(
              color: theme.accentGold,
              borderRadius:
              BorderRadius.circular(4),
            ),
          ),

          SizedBox(width: 8.w),

          Text(
            title.toUpperCase(),
            style: TextStyle(
              fontSize: 10.sp,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.2,
              color:
              theme.textSecondary,
            ),
          ),
        ],
      ),
    );
  }


  // Widget _section(String title) {
  //   return Padding(
  //     padding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
  //     child: Text(
  //       title.toUpperCase(),
  //       style: const TextStyle(
  //         fontSize: 12,
  //         fontWeight: FontWeight.bold,
  //         color: AppColors.textLight,
  //       ),
  //     ),
  //   );
  // }

  Widget _divider() => const Divider(height: 24);

  Widget _item(
      BuildContext context,
      IconData icon,
      String title,
      String? value,
      ) {
    final theme = context.appTheme;
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: 12.w,
        vertical: 3.h,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius:
          BorderRadius.circular(16.r),
          onTap: () {
            Navigator.pop(context);

            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) =>
                    SideMenuDetailScreen(
                      title: title,
                      content: value ?? "N/A",
                    ),
              ),
            );
          },
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: 12.w,
              vertical: 12.h,
            ),
            decoration: BoxDecoration(
              color: theme.cardBg,
              borderRadius:
              BorderRadius.circular(16.r),
              border: Border.all(
                color: theme.border,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black
                      .withOpacity(.03),
                  blurRadius: 10,
                  offset:
                  const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              children: [

                Container(
                  width: 40.w,
                  height: 40.w,
                  decoration: BoxDecoration(
                    color: theme.primary
                        .withOpacity(.08),
                    borderRadius:
                    BorderRadius.circular(
                        12.r),
                  ),
                  child: Icon(
                    icon,
                    color:
                    theme.primaryAccent,
                  ),
                ),

                SizedBox(width: 12.w),

                Expanded(
                  child: Text(
                    title,
                    style: TextStyle(
                      fontSize: 13.sp,
                      fontWeight:
                      FontWeight.w600,
                      color: theme.textMain,
                    ),
                  ),
                ),

                Icon(
                  Icons.arrow_forward_ios,
                  size: 14.sp,
                  color:
                  theme.accentGold,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }


  // Widget _item(
  //     BuildContext context, IconData icon, String title, String? value) {
  //   return ListTile(
  //     leading: Icon(icon, color: AppColors.primary),
  //     title: Text(title,
  //               textAlign: TextAlign.justify),
  //     onTap: () {
  //       Navigator.pop(context);
  //       Navigator.push(
  //         context,
  //         MaterialPageRoute(
  //           builder: (_) =>
  //               SideMenuDetailScreen(title: title, content: value ?? "N/A"),
  //         ),
  //       );
  //     },
  //   );
  // }

  Widget _imageItem(
      BuildContext context, IconData icon, String title, String? imageUrl) {
    final theme = context.appTheme;
    return ListTile(
      leading: Icon(icon, color: theme.primaryAccent),
      title: Text(title, style: TextStyle(color: theme.textMain)),
      trailing: Icon(Icons.arrow_forward_ios, size: 14, color: theme.accentGold),
      onTap: () {
        Navigator.pop(context);
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) =>
                SideMenuDetailScreen(title: title, imageUrl: imageUrl),
          ),
        );
      },
    );
  }

  Widget _navigateItem(BuildContext context, IconData icon, String title,
      VoidCallback onTap) {
    final theme = context.appTheme;
    return ListTile(
      leading: Icon(icon, color: theme.primaryAccent),
      title: Text(title, style: TextStyle(color: theme.textMain)),
      trailing: Icon(Icons.arrow_forward_ios, size: 16, color: theme.accentGold),
      onTap: onTap,
    );
  }
}

// ─────────────────────────────────────────────────────────────
//  DETAIL SCREEN
// ─────────────────────────────────────────────────────────────

class SideMenuDetailScreen extends StatefulWidget {
  final String title;
  final String? content;
  final String? imageUrl;

  const SideMenuDetailScreen({
    super.key,
    required this.title,
    this.content,
    this.imageUrl,
  });

  @override
  State<SideMenuDetailScreen> createState() => _SideMenuDetailScreenState();
}

class _SideMenuDetailScreenState extends State<SideMenuDetailScreen>
    with TickerProviderStateMixin {
  final TransformationController _transformController = TransformationController();

  late AnimationController _floatController;
  late Animation<double> _floatAnimation;

  late AnimationController _entranceController;
  late Animation<double> _entranceOffset;
  late Animation<double> _entranceOpacity;

  bool get isLayout =>
      widget.title.toLowerCase().contains("layout") ||
          widget.title.toLowerCase().contains("floor");


  bool get isPdf {
    final url = widget.imageUrl?.toLowerCase() ?? '';

    return url.endsWith('.pdf') ||
        url.contains('.pdf');
  }

  bool get isImage {
    final url = widget.imageUrl?.toLowerCase() ?? '';

    return url.endsWith('.jpg') ||
        url.endsWith('.jpeg') ||
        url.endsWith('.png') ||
        url.endsWith('.webp') ||
        url.contains('.jpg') ||
        url.contains('.jpeg') ||
        url.contains('.png') ||
        url.contains('.webp');
  }

  bool get hasUrl {
    return widget.imageUrl != null &&
        widget.imageUrl!.trim().isNotEmpty;
  }



  @override
  void initState() {
    super.initState();

    // Floating loop animation
    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..repeat(reverse: true);

    _floatAnimation = Tween<double>(begin: -7, end: 7).animate(
      CurvedAnimation(parent: _floatController, curve: Curves.easeInOut),
    );

    // Entrance slide-up animation
    _entranceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 650),
    );

    _entranceOffset = Tween<double>(begin: 40, end: 0).animate(
      CurvedAnimation(parent: _entranceController, curve: Curves.easeOut),
    );

    _entranceOpacity = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _entranceController, curve: Curves.easeOut),
    );

    _entranceController.forward();
  }

  @override
  void dispose() {
    _floatController.dispose();
    _entranceController.dispose();
    _transformController.dispose();
    super.dispose();
  }

  IconData _getIcon() {
    final t = widget.title.toLowerCase();
    if (t.contains("venue")) return Icons.location_on_rounded;
    if (t.contains("speaker")) return Icons.mic_rounded;
    if (t.contains("session")) return Icons.schedule_rounded;
    if (t.contains("partner")) return Icons.handshake_rounded;
    if (t.contains("support")) return Icons.support_agent_rounded;
    if (t.contains("privacy")) return Icons.privacy_tip_rounded;
    if (t.contains("sponsor")) return Icons.workspace_premium_rounded;
    if (t.contains("organiser") || t.contains("organizer"))
      return Icons.business_center_rounded;
    if (t.contains("terms")) return Icons.gavel_rounded;
    if (t.contains("category")) return Icons.category_rounded;
    if (t.contains("app")) return Icons.apps_rounded;
    return Icons.info_rounded;
  }

  void _zoom(double scale) {
    final matrix = _transformController.value.clone();
    matrix.scale(scale);
    _transformController.value = matrix;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.appTheme.bg,
      extendBodyBehindAppBar: true,
      appBar: _gradientAppBar(),

      body: _buildBody(),

      // body: widget.imageUrl != null && isLayout
      //     ? _halfScreenLayout()
      //     : _textView(),
    );
  }


  Widget _buildBody() {

    if (hasUrl) {

      if (isPdf) {
        return _pdfView();
      }

      if (isImage) {
        return _halfScreenLayout();
      }

      return _noFileFound();
    }

    return _textView();
  }


  Widget _pdfView() {
    return Padding(
      padding: EdgeInsets.only(top: 90.h),
      child: SfPdfViewer.network(
        widget.imageUrl!,
      ),
    );
  }


  Widget _noFileFound() {
    final theme = context.appTheme;
    return Center(
      child: Container(
        margin: EdgeInsets.all(24.w),
        padding: EdgeInsets.all(24.w),
        decoration: BoxDecoration(
          color: theme.cardBg,
          borderRadius: BorderRadius.circular(20.r),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [

            Icon(
              Icons.insert_drive_file_outlined,
              size: 70.sp,
              color: theme.primaryAccent,
            ),

            SizedBox(height: 12.h),

            Text(
              "File Not Available",
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.w700,
                color: theme.textMain,
              ),
            ),

            SizedBox(height: 8.h),

            Text(
              "This exhibition does not have a valid file.",
              textAlign: TextAlign.center,
              style: TextStyle(color: theme.textSecondary),
            ),
          ],
        ),
      ),
    );
  }

  // ── GRADIENT APPBAR ──────────────────────────────────────────

  PreferredSizeWidget _gradientAppBar() {
    return PreferredSize(
      preferredSize: const Size.fromHeight(kToolbarHeight),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              context.appTheme.primary,
              context.appTheme.primaryLight,
            ],
          ),
        ),
        child: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          title: Text(
            widget.title,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.3,
            ),
          ),
          iconTheme: const IconThemeData(color: Colors.white),
        ),
      ),
    );
  }

  // ── FLOOR PLAN ───────────────────────────────────────────────

  Widget _halfScreenLayout() {
    return Column(
      children: [
        SizedBox(
          height: MediaQuery.of(context).size.height * 0.45,
          child: Stack(
            children: [
              InteractiveViewer(
                transformationController: _transformController,
                minScale: 1,
                maxScale: 5,
                child: Center(
                  child: ApiImage(
                    imageUrl: widget.imageUrl!,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              Positioned(
                right: 12,
                bottom: 12,
                child: Column(
                  children: [
                    _zoomButton(Icons.add, () => _zoom(1.2)),
                    const SizedBox(height: 8),
                    _zoomButton(Icons.remove, () => _zoom(0.8)),
                  ],
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(16),
            width: double.infinity,
            decoration: BoxDecoration(
              color: context.appTheme.surface,
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.info_outline, color: context.appTheme.primaryAccent),
                    SizedBox(width: 8),
                    Text(
                      "Layout Instructions",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: context.appTheme.textMain,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 12),
                Text(
                  "• Pinch to zoom\n"
                      "• Drag to move the layout\n"
                      "• Use + / − buttons for precise zooming\n"
                      "• Refer stall numbers for easy navigation",
                  style: TextStyle(fontSize: 14, height: 1.6, color: context.appTheme.textSecondary),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // ── TEXT VIEW ────────────────────────────────────────────────

  Widget _textView() {
    final theme = context.appTheme;
    final content =
    widget.content?.trim().isNotEmpty == true ? widget.content! : "N/A";

    return AnimatedBuilder(
      animation: _entranceController,
      builder: (_, child) => Transform.translate(
        offset: Offset(0, _entranceOffset.value),
        child: Opacity(opacity: _entranceOpacity.value, child: child),
      ),
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(20.w, 100.h, 20.w, 28.h),
        child: Column(
          children: [
            // ── HERO CARD ──────────────────────────────────────
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(
                  horizontal: 24.w, vertical: 32.h),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    theme.primary,
                    theme.primaryLight,
                  ],
                ),
                borderRadius: BorderRadius.circular(32.r),
                boxShadow: [
                  BoxShadow(
                    color: theme.primary.withOpacity(0.30),
                    blurRadius: 28,
                    offset: const Offset(0, 12),
                  ),
                  BoxShadow(
                    color: theme.accentGold.withOpacity(0.14),
                    blurRadius: 48,
                    spreadRadius: 4,
                  ),
                ],
              ),
              child: Column(
                children: [
                  // App logo
                  Container(
                    width: 72.w,
                    height: 72.w,
                    padding: EdgeInsets.all(14.w),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white.withOpacity(0.12),
                      border: Border.all(
                          color: Colors.white.withOpacity(0.18), width: 1.5),
                    ),
                    child: Image.asset("assets/images/applogo.png",
                        fit: BoxFit.contain),
                  ),

                  SizedBox(height: 24.h),

                  // Floating icon
                  AnimatedBuilder(
                    animation: _floatAnimation,
                    builder: (_, child) => Transform.translate(
                      offset: Offset(0, _floatAnimation.value),
                      child: child,
                    ),
                    child: Container(
                      width: 68.w,
                      height: 68.w,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white.withOpacity(0.14),
                        border: Border.all(
                            color: theme.accentGoldLight.withOpacity(0.35),
                            width: 1.5),
                      ),
                      child: Icon(
                        _getIcon(),
                        size: 32.sp,
                        color: theme.accentGoldLight,
                      ),
                    ),
                  ),

                  SizedBox(height: 20.h),

                  // Section label
                  Text(
                    widget.title.toUpperCase(),
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: theme.accentGoldLight,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.6,
                      fontSize: 10.sp,
                    ),
                  ),

                  SizedBox(height: 14.h),

                  // Divider line
                  Container(
                    height: 1,
                    width: 48.w,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.25),
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),

                  SizedBox(height: 18.h),

                  // Main content — shown ONCE here only

                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(
                      horizontal: 12.w,
                    ),
                    child: Text(
                      content,
                      textAlign: TextAlign.justify,
                      style: TextStyle(
                        fontSize: 15.sp,
                        height: 1.9,
                        fontWeight: FontWeight.w400,
                        color: Colors.white,
                      ),
                    ),
                  ),

                  // Text(
                  //   content,
                  //   textAlign: TextAlign.center,
                  //   style: TextStyle(
                  //     fontSize: 16.sp,
                  //     height: 1.75,
                  //     fontWeight: FontWeight.w500,
                  //     color: Colors.white,
                  //   ),
                  // ),

                  SizedBox(height: 24.h),

                  // Chips
                  Wrap(
                    alignment: WrapAlignment.center,
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      _InfoChip(
                          icon: Icons.verified,
                          text: "Verified",
                          color: theme.sage),
                      _InfoChip(
                          icon: Icons.event,
                          text: "Exhibition",
                          color: theme.accentGold),
                      _InfoChip(
                          icon: Icons.info,
                          text: "Details",
                          color: theme.accent),
                    ],
                  ),
                ],
              ),
            ),

            SizedBox(height: 20.h),

            // ── QUICK TIPS CARD (no content duplication) ──────
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(18.w),
              decoration: BoxDecoration(
                color: theme.cardBg,
                borderRadius: BorderRadius.circular(20.r),
                border: Border.all(color: theme.border),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.04),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 40.w,
                    height: 40.w,
                    decoration: BoxDecoration(
                      color: theme.primary.withOpacity(0.08),
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: Icon(
                      Icons.lightbulb_outline_rounded,
                      color: theme.primaryAccent,
                      size: 20.sp,
                    ),
                  ),
                  SizedBox(width: 14.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Tip",
                          style: TextStyle(
                            fontSize: 13.sp,
                            fontWeight: FontWeight.w700,
                            color: theme.textMain,
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          "Tap any section in the menu for detailed exhibition info.",
                          style: TextStyle(
                            fontSize: 12.sp,
                            height: 1.6,
                            color: theme.textSecondary,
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

  Widget _zoomButton(IconData icon, VoidCallback onTap) {
    return Material(
      elevation: 4,
      color: context.appTheme.surface,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Icon(icon, color: context.appTheme.primaryAccent),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
//  INFO CHIP
// ─────────────────────────────────────────────────────────────

class _InfoChip extends StatelessWidget {
  final IconData icon;
  final String text;
  final Color color;

  const _InfoChip({
    required this.icon,
    required this.text,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 7.h),
      decoration: BoxDecoration(
        color: color.withOpacity(0.13),
        borderRadius: BorderRadius.circular(30.r),
        border: Border.all(color: color.withOpacity(0.25), width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13.sp, color: color),
          SizedBox(width: 5.w),
          Text(
            text,
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.w600,
              fontSize: 11.sp,
            ),
          ),
        ],
      ),
    );
  }
}