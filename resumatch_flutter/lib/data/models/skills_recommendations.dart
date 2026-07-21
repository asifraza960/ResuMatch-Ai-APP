class SkillsRecommendations {
  final List<String> technical;
  final List<String> soft;
  final List<String> certifications;

  const SkillsRecommendations({
    required this.technical,
    required this.soft,
    required this.certifications,
  });

  factory SkillsRecommendations.fromJson(Map<String, dynamic> json) {
    return SkillsRecommendations(
      technical:
          (json['technical'] as List?)?.map((e) => e as String).toList() ?? [],
      soft: (json['soft'] as List?)?.map((e) => e as String).toList() ?? [],
      certifications:
          (json['certifications'] as List?)?.map((e) => e as String).toList() ??
              [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'technical': technical,
      'soft': soft,
      'certifications': certifications,
    };
  }
}
