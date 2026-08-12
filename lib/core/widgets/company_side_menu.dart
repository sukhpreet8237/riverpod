// import 'package:flutter/material.dart';
// import 'package:go_router/go_router.dart';
//
// class CompanySideMenu extends StatelessWidget {
//   const CompanySideMenu({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Drawer(
//       child: ListView(
//         padding: EdgeInsets.zero,
//         children: [
//           DrawerHeader(
//
//             decoration: const BoxDecoration(color: Colors.blueAccent),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 CircleAvatar(radius: 30,backgroundColor: Colors.white),
//                 SizedBox(height: 12),
//                 Text("Company Menu", style: TextStyle(color: Colors.white,fontSize: 18))
//               ],
//             ),
//           ),
//
//           _tile(context,"About Company",Icons.info, "/about-company"),
//           _tile(context,"Contact Details", Icons.details, "/contact-details"),
//           _tile(context,"Address", Icons.location_city, "/company-address"),
//           _tile(context,"Website", Icons.web, "/website"),
//           _tile(context,"Product List", Icons.production_quantity_limits, "/product-list"),
//           _tile(context,"Product Category",Icons.category,"/Product-Category-List"),
//           _tile(context,"Product Videos",Icons.video_settings,"/Product-Videos"),
//           _tile(context,"Product Catalogue",Icons.picture_as_pdf,"/product-Catalogue")
//
//         ],
//       ),
//     );
//   }
//
//   Widget _tile(BuildContext context, String title, IconData icon, String route) {
//     return ListTile(
//       leading: Icon(icon,color: Colors.blueAccent),
//      title: Text(title),
//       onTap: () => context.push(route),
//     );
//   }
// }


// ===============================================
// FILE 2: company_side_menu.dart
// ===============================================

// ===============================================
// FILE 3: company_side_menu.dart (UPDATED)
// ===============================================

import 'package:flutter/material.dart';
import 'package:riverpod_sm_practise/features/auth/model/company_modeel.dart';
import 'package:riverpod_sm_practise/features/auth/presentation/product_list_screen.dart';
import '../../core/theme/app_colors.dart';

class CompanySideMenu extends StatelessWidget {
  final Company company;
  final Function(String) onLaunchUrl;
  final Function(String) onPhoneCall;
  final Function(String) onEmail;

  const CompanySideMenu({
    super.key,
    required this.company,
    required this.onLaunchUrl,
    required this.onPhoneCall,
    required this.onEmail,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: context.appTheme.surface,
      child: Column(
        children: [
          _header(context),
          Expanded(
            child: ListView(
              padding: EdgeInsets.only(
                bottom: 16 + MediaQuery.of(context).padding.bottom,
              ),
              children: [
                _section(context, "Company Info"),
                _item(context, Icons.info, "About Company", company.about),
                _actionItem(
                  context,
                  Icons.email,
                  "Email",
                  company.email,
                      () => onEmail(company.email),
                ),
                _actionItem(
                  context,
                  Icons.phone,
                  "Phone Number",
                  company.phoneNumber,
                      () => onPhoneCall(company.phoneNumber),
                ),
                _item(context, Icons.location_on, "Address",
                    "${company.address}${company.pincode.isNotEmpty ? '\nPincode: ${company.pincode}' : ''}"),
                _item(context, Icons.business, "Nature", company.nature),

                if ((company.hallNo != null && company.hallNo!.isNotEmpty) ||
                    (company.stallNo != null && company.stallNo!.isNotEmpty))
                  _item(
                    context,
                    Icons.store,
                    "Hall & Stall Number",
                    [
                      if (company.hallNo != null && company.hallNo!.isNotEmpty)
                        "Hall: ${company.hallNo}",
                      if (company.stallNo != null && company.stallNo!.isNotEmpty)
                        "Stall: ${company.stallNo}",
                    ].join(' · '),
                  ),

                _divider(),

                _section(context, "Website & Links"),
                if (company.website.isNotEmpty)
                  _actionItem(
                    context,
                    Icons.language,
                    "Company Website",
                    company.website,
                        () => onLaunchUrl(company.website),
                  ),

                _divider(),

                _section(context, "Products"),
                _navigateItem(
                  context,
                  Icons.inventory,
                  "Product List",
                      () {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ProductListScreen(companyId: company.id),
                      ),
                    );
                  },
                ),

                _divider(),

                _section(context, "Additional Info"),
                _item(
                  context,
                  Icons.category,
                  "Product Categories",
                  "View all product categories offered by ${company.name}",
                ),
                _item(
                  context,
                  Icons.video_library,
                  "Product Videos",
                  "Browse product demonstration videos",
                ),
                _item(
                  context,
                  Icons.picture_as_pdf,
                  "Product Catalogue",
                  "Download ${company.name} product catalogue",
                ),

                _divider(),

                _item(
                  context,
                  Icons.apps,
                  "About App",
                  "This app helps users explore exhibitions, companies, and products easily.",
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ================= UI PARTS =================

  Widget _header(BuildContext context) {
    final theme = context.appTheme;
    return Container(
      height: 200,
      padding: const EdgeInsets.fromLTRB(16, 50, 16, 16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [theme.primary, theme.primaryLight],
        ),
      ),
      alignment: Alignment.bottomLeft,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (company.stallNo != null && company.stallNo!.isNotEmpty)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.3),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                "${company.hallNo ?? 'Hall'} - ${company.stallNo}",
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          const SizedBox(height: 8),
          Text(
            company.name,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _section(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
      child: Text(
        title.toUpperCase(),
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: context.appTheme.textSecondary,
        ),
      ),
    );
  }

  Widget _divider() => const Divider(height: 24);

  Widget _item(
      BuildContext context, IconData icon, String title, String? value) {
    return ListTile(
      leading: Icon(icon, color: context.appTheme.primaryAccent),
      title: Text(title, style: TextStyle(color: context.appTheme.textMain)),
      onTap: () {
        Navigator.pop(context);
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => CompanySideMenuDetailScreen(
              icon: icon,
              title: title,
              content: value ?? "N/A",
            ),
          ),
        );
      },
    );
  }

  Widget _actionItem(
      BuildContext context, IconData icon, String title, String value, VoidCallback onTap) {
    final theme = context.appTheme;
    return ListTile(
      leading: Icon(icon, color: theme.primaryAccent),
      title: Text(title, style: TextStyle(color: theme.textMain)),
      subtitle: Text(
        value,
        style: TextStyle(fontSize: 12, color: theme.textSecondary),
      ),
      trailing: Icon(Icons.open_in_new, size: 18, color: theme.accentGold),
      onTap: () {
        Navigator.pop(context);
        onTap();
      },
    );
  }

  Widget _navigateItem(
      BuildContext context, IconData icon, String title, VoidCallback onTap) {
    final theme = context.appTheme;
    return ListTile(
      leading: Icon(icon, color: theme.primaryAccent),
      title: Text(title, style: TextStyle(color: theme.textMain)),
      trailing: Icon(Icons.arrow_forward_ios, size: 16, color: theme.accentGold),
      onTap: onTap,
    );
  }
}

// ===============================================
// COMPANY SIDE MENU DETAIL SCREEN
// ===============================================

class CompanySideMenuDetailScreen extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? content;

  const CompanySideMenuDetailScreen({
    super.key,
    required this.icon,
    required this.title,
    this.content,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    return Scaffold(
      backgroundColor: theme.bg,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            expandedHeight: 180,
            elevation: 0,
            backgroundColor: theme.primary,
            iconTheme: const IconThemeData(color: Colors.white),
            flexibleSpace: FlexibleSpaceBar(
              titlePadding: const EdgeInsets.only(left: 56, bottom: 16, right: 16),
              title: Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                ),
              ),
              background: Container(
                decoration: BoxDecoration(gradient: theme.navyGradient),
                child: Center(
                  child: Container(
                    width: 64,
                    height: 64,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white.withOpacity(0.10),
                      border: Border.all(color: theme.accentGold, width: 1.5),
                      boxShadow: [
                        BoxShadow(
                          color: theme.accentGold.withOpacity(0.25),
                          blurRadius: 24,
                          spreadRadius: 1,
                        ),
                      ],
                    ),
                    child: Icon(icon, color: theme.accentGold, size: 28),
                  ),
                ),
              ),
            ),
          ),
          SliverPadding(
            padding: EdgeInsets.fromLTRB(
              16,
              16,
              16,
              32 + MediaQuery.of(context).padding.bottom,
            ),
            sliver: SliverToBoxAdapter(
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: theme.cardBg,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: theme.border, width: 1),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 14,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Text(
                  content ?? "No data available",
                  textAlign: TextAlign.justify,
                  style: TextStyle(
                    fontSize: 14.5,
                    height: 1.7,
                    color: theme.textMain,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}