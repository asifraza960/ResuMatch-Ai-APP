import 'analysis_result.dart';

class OptimizationItem {
  final String id;
  final String role;
  final String company;
  final int matchScore;
  final String date;
  final String logo;
  final String jobDescription;
  final String resumeText;
  final AnalysisResult result;

  const OptimizationItem({
    required this.id,
    required this.role,
    required this.company,
    required this.matchScore,
    required this.date,
    required this.logo,
    required this.jobDescription,
    required this.resumeText,
    required this.result,
  });

  factory OptimizationItem.fromJson(Map<String, dynamic> json) {
    return OptimizationItem(
      id: json['id'] as String,
      role: json['role'] as String,
      company: json['company'] as String,
      matchScore: json['matchScore'] as int,
      date: json['date'] as String,
      logo: json['logo'] as String,
      jobDescription: json['jobDescription'] as String,
      resumeText: json['resumeText'] as String,
      result: AnalysisResult.fromJson(json['result'] as Map<String, dynamic>),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'role': role,
      'company': company,
      'matchScore': matchScore,
      'date': date,
      'logo': logo,
      'jobDescription': jobDescription,
      'resumeText': resumeText,
      'result': result.toJson(),
    };
  }
}
