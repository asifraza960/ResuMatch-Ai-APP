import 'optimized_bullet.dart';
import 'weak_section.dart';
import 'grammar_improvement.dart';
import 'professional_summary_improvement.dart';
import 'skills_recommendations.dart';
import 'job_description_match.dart';

class AnalysisResult {
  // Core Scores
  final int atsScore;
  final int matchScore;
  final int resumeQualityScore;

  // Feedback
  final String feedback;
  final String proTip;

  // Skills & Keywords
  final List<String> keySkillsAdded;
  final List<String> missingKeywords;
  final List<String> missingSkills;

  // Improvements
  final List<WeakSection> weakSections;
  final List<GrammarImprovement> grammarImprovements;
  final List<OptimizedBullet> optimizedBulletPoints;
  final ProfessionalSummaryImprovement? professionalSummaryImprovement;
  final SkillsRecommendations? skillsRecommendations;
  final JobDescriptionMatch? jobDescriptionMatch;

  const AnalysisResult({
    required this.atsScore,
    required this.matchScore,
    required this.resumeQualityScore,
    required this.feedback,
    required this.proTip,
    required this.keySkillsAdded,
    required this.missingKeywords,
    required this.missingSkills,
    required this.weakSections,
    required this.grammarImprovements,
    required this.optimizedBulletPoints,
    this.professionalSummaryImprovement,
    this.skillsRecommendations,
    this.jobDescriptionMatch,
  });

  // Backward compatibility - returns matchScore as main score
  int get score => matchScore;

  factory AnalysisResult.fromJson(Map<String, dynamic> json) {
    final matchScore = json['matchScore'] as int? ?? 0;
    return AnalysisResult(
      atsScore: json['atsScore'] as int? ?? matchScore,
      matchScore: matchScore,
      resumeQualityScore:
          json['resumeQualityScore'] as int? ?? matchScore,
      feedback: json['feedback'] as String? ?? '',
      proTip: json['proTip'] as String? ?? '',
      keySkillsAdded:
          (json['keySkillsAdded'] as List?)
              ?.map((e) => e as String)
              .toList() ??
          [],
      missingKeywords: (json['missingKeywords'] as List?)
              ?.map((e) => e as String)
              .toList() ??
          [],
      missingSkills:
          (json['missingSkills'] as List?)
              ?.map((e) => e as String)
              .toList() ??
          [],
      weakSections: (json['weakSections'] as List?)
              ?.map((e) => WeakSection.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      grammarImprovements: (json['grammarImprovements'] as List?)
              ?.map(
                  (e) => GrammarImprovement.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      optimizedBulletPoints:
          (json['optimizedBulletPoints'] as List?)
              ?.map((e) => OptimizedBullet.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      professionalSummaryImprovement:
          json['professionalSummaryImprovement'] != null
              ? ProfessionalSummaryImprovement.fromJson(
                  json['professionalSummaryImprovement']
                      as Map<String, dynamic>)
              : null,
      skillsRecommendations: json['skillsRecommendations'] != null
          ? SkillsRecommendations.fromJson(
              json['skillsRecommendations'] as Map<String, dynamic>)
          : null,
      jobDescriptionMatch: json['jobDescriptionMatch'] != null
          ? JobDescriptionMatch.fromJson(
              json['jobDescriptionMatch'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'atsScore': atsScore,
      'matchScore': matchScore,
      'resumeQualityScore': resumeQualityScore,
      'feedback': feedback,
      'proTip': proTip,
      'keySkillsAdded': keySkillsAdded,
      'missingKeywords': missingKeywords,
      'missingSkills': missingSkills,
      'weakSections': weakSections.map((e) => e.toJson()).toList(),
      'grammarImprovements':
          grammarImprovements.map((e) => e.toJson()).toList(),
      'optimizedBulletPoints':
          optimizedBulletPoints.map((e) => e.toJson()).toList(),
      'professionalSummaryImprovement':
          professionalSummaryImprovement?.toJson(),
      'skillsRecommendations': skillsRecommendations?.toJson(),
      'jobDescriptionMatch': jobDescriptionMatch?.toJson(),
    };
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is AnalysisResult &&
        other.atsScore == atsScore &&
        other.matchScore == matchScore &&
        other.resumeQualityScore == resumeQualityScore &&
        other.feedback == feedback &&
        other.proTip == proTip &&
        _listEquals(other.keySkillsAdded, keySkillsAdded) &&
        _listEquals(other.missingKeywords, missingKeywords) &&
        _listEquals(other.missingSkills, missingSkills) &&
        _listEquals(other.weakSections, weakSections) &&
        _listEquals(other.grammarImprovements, grammarImprovements) &&
        _listEquals(other.optimizedBulletPoints, optimizedBulletPoints) &&
        other.professionalSummaryImprovement ==
            professionalSummaryImprovement &&
        other.skillsRecommendations == skillsRecommendations &&
        other.jobDescriptionMatch == jobDescriptionMatch;
  }

  @override
  int get hashCode {
    return Object.hash(
      atsScore,
      matchScore,
      resumeQualityScore,
      feedback,
      proTip,
      Object.hashAll(keySkillsAdded),
      Object.hashAll(missingKeywords),
      Object.hashAll(missingSkills),
      Object.hashAll(weakSections),
      Object.hashAll(grammarImprovements),
      Object.hashAll(optimizedBulletPoints),
      professionalSummaryImprovement,
      skillsRecommendations,
      jobDescriptionMatch,
    );
  }

  bool _listEquals<T>(List<T> a, List<T> b) {
    if (a.length != b.length) return false;
    for (int i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }
}
