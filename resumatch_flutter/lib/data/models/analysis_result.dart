import 'optimized_bullet.dart';

class AnalysisResult {
  final int matchScore;
  final String feedback;
  final List<String> keySkillsAdded;
  final List<OptimizedBullet> optimizedBulletPoints;
  final String proTip;

  const AnalysisResult({
    required this.matchScore,
    required this.feedback,
    required this.keySkillsAdded,
    required this.optimizedBulletPoints,
    required this.proTip,
  });

  factory AnalysisResult.fromJson(Map<String, dynamic> json) {
    return AnalysisResult(
      matchScore: json['matchScore'] as int,
      feedback: json['feedback'] as String,
      keySkillsAdded: List<String>.from(json['keySkillsAdded'] as List),
      optimizedBulletPoints: (json['optimizedBulletPoints'] as List)
          .map((e) => OptimizedBullet.fromJson(e as Map<String, dynamic>))
          .toList(),
      proTip: json['proTip'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'matchScore': matchScore,
      'feedback': feedback,
      'keySkillsAdded': keySkillsAdded,
      'optimizedBulletPoints':
          optimizedBulletPoints.map((e) => e.toJson()).toList(),
      'proTip': proTip,
    };
  }
}
