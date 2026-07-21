class WeakSection {
  final String section;
  final String issue;
  final String suggestion;

  const WeakSection({
    required this.section,
    required this.issue,
    required this.suggestion,
  });

  factory WeakSection.fromJson(Map<String, dynamic> json) {
    return WeakSection(
      section: json['section'] as String,
      issue: json['issue'] as String,
      suggestion: json['suggestion'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'section': section,
      'issue': issue,
      'suggestion': suggestion,
    };
  }
}
