
import 'dart:core';

class TermsModel {
  final String title;
  final String subTitle;
  final String effectiveDate;
  final List<TermsSection> section;


  TermsModel({
    required this.title,
    required this.subTitle,
    required this.effectiveDate,
    required this.section,

});

   factory TermsModel.fromJson(Map<String, dynamic> json) {
    final rawText = json['terms'] as String? ?? '';
    final date = json['date'] as String? ?? '';

    DateTime? parsedDate;
    try {
      parsedDate = DateTime.parse(date); }
      catch (_) {}
      final effectiveDate = parsedDate != null ? _formatDate(parsedDate) : date;

      return TermsModel(
        title: json['tittle_terms'] as String? ?? "Terms and Conditions",
        subTitle: json['sub_terms'] as String? ?? '',
        effectiveDate: effectiveDate,
        section: _parseSections(rawText),
      );
    }


    static String _formatDate(DateTime date) {
     const months = [
       '', 'January', 'February', 'March', 'April', 'May', 'June',
       'July','August', 'September', 'October', 'November', 'December'
     ];
     return '${date.day} ${months[date.month]} ${date.year}';

}

  static List<TermsSection> _parseSections(String rawText) {
     final headingRegex = RegExp(r'(?=\d+\.\s+[A-Z][^\n]+)');
     final parts = rawText.split(headingRegex);
     final sections = <TermsSection>[];

     for (final part in parts) {
       final trimmed = part.trim();
       if (trimmed.isEmpty) continue;

       final newlineIndex = trimmed.indexOf('\n');
       if (newlineIndex == -1) continue;

       final heading = trimmed.substring(0, newlineIndex).trim();
       final content = trimmed.substring(newlineIndex + 1).trim();


       if (!RegExp(r'^\d+\.').hasMatch(heading)) continue;
       if (heading.isNotEmpty && content.isNotEmpty) {
         sections.add(TermsSection(heading: heading, content: content));
       }
     }

     return sections;
  }
}

class TermsSection {
   final String heading;
   final String content;
   TermsSection({required this.heading, required this.content});
}