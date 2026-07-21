class GrammarImprovement {
  final String original;
  final String improved;
  final String reason;

  const GrammarImprovement({
    required this.original,
    required this.improved,
    required this.reason,
  });

  factory GrammarImprovement.fromJson(Map<String, dynamic> json) {
    return GrammarImprovement(
      original: json['original'] as String,
      improved: json['improved'] as String,
      reason: json['reason'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'original': original,
      'improved': improved,
      'reason': reason,
    };
  }
}
