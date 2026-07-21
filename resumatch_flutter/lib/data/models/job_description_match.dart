class JobDescriptionMatch {
  final List<String> strengths;
  final List<String> gaps;
  final String alignment;

  const JobDescriptionMatch({
    required this.strengths,
    required this.gaps,
    required this.alignment,
  });

  factory JobDescriptionMatch.fromJson(Map<String, dynamic> json) {
    return JobDescriptionMatch(
      strengths:
          (json['strengths'] as List?)?.map((e) => e as String).toList() ?? [],
      gaps: (json['gaps'] as List?)?.map((e) => e as String).toList() ?? [],
      alignment: json['alignment'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'strengths': strengths,
      'gaps': gaps,
      'alignment': alignment,
    };
  }
}
