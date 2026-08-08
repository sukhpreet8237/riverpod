//
// class PrivacyPolicyModel {
//   final String title;
//   final String effectiveDate;
//   final List<PrivacySection> sections;
//
//   PrivacyPolicyModel({
//     required this.title,
//     required this.effectiveDate,
//     required this.sections,
// });
// }
//
// class PrivacySection {
//   final String heading;
//   final String content;
//
//   PrivacySection({
//     required this.heading,
//     required this.content,
// });
// }
//
//
//
//
//
//
//
//
//
//
//

















class PrivacyPolicyModel {
  final String title;
  final String subTitle;
  final String effectiveDate;
  final List<PrivacySection> sections;

  PrivacyPolicyModel({
    required this.title,
    required this.subTitle,
    required this.effectiveDate,
    required this.sections,
  });

  factory PrivacyPolicyModel.fromJson(Map<String, dynamic> json) {
    final rawText = json['Privacy_policy'] as String? ?? '';
    final date = json['date'] as String? ?? '';

    DateTime? parsedDate;
    try { parsedDate = DateTime.parse(date); } catch (_) {}

    final effectiveDate = parsedDate != null ? _formatDate(parsedDate) : date;

    return PrivacyPolicyModel(
      title: json['tittle_Privacy_policy'] as String? ?? 'Privacy Policy',
      subTitle: json['sub_Privacy_policy'] as String? ?? '',
      effectiveDate: effectiveDate,
      sections: _parseSections(rawText),
    );
  }

  static String _formatDate(DateTime date) {
    const months = [
      '', 'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December'
    ];
    return '${date.day} ${months[date.month]} ${date.year}';
  }

  static List<PrivacySection> _parseSections(String rawText) {
    final headingRegex = RegExp(r'(?=\d+\.\s+[A-Z][^\n]+)');
    final parts = rawText.split(headingRegex);
    final sections = <PrivacySection>[];

    for (final part in parts) {
      final trimmed = part.trim();
      if (trimmed.isEmpty) continue;

      final newlineIndex = trimmed.indexOf('\n');
      if (newlineIndex == -1) continue;

      final heading = trimmed.substring(0, newlineIndex).trim();
      final content = trimmed.substring(newlineIndex + 1).trim();

      if (!RegExp(r'^\d+\.').hasMatch(heading)) continue;
      if (heading.isNotEmpty && content.isNotEmpty) {
        sections.add(PrivacySection(heading: heading, content: content));
      }
    }

    return sections;
  }
}

class PrivacySection {
  final String heading;
  final String content;
  PrivacySection({required this.heading, required this.content});
}








































