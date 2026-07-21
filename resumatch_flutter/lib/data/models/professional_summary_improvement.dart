class ProfessionalSummaryImprovement {
  final String original;
  final String optimized;
  final List<String> keyPoints;

  const ProfessionalSummaryImprovement({
    required this.original,
    required this.optimized,
    required this.keyPoints,
  });

  factory ProfessionalSummaryImprovement.fromJson(Map<String, dynamic> json) {
    return ProfessionalSummaryImprovement(
      original: json['original'] as String,
      optimized: json['optimized'] as String,
      keyPoints:
          (json['keyPoints'] as List?)?.map((e) => e as String).toList() ?? [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'original': original,
      'optimized': optimized,
      'keyPoints': keyPoints,
    };
  }
}
