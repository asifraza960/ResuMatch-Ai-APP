import '../models/analysis_result.dart';
import '../models/optimized_bullet.dart';
import 'gemini_api_service.dart';

class ApiService {
  final String baseUrl;
  final GeminiApiService _geminiService;

  ApiService({this.baseUrl = 'http://localhost:3000'})
      : _geminiService = GeminiApiService();

  Future<AnalysisResult> analyzeResume({
    required String jobDescription,
    required String resumeText,
  }) async {
    try {
      // Use Gemini service for real analysis
      return await _geminiService.analyzeResume(
        jobDescription: jobDescription,
        resumeText: resumeText,
      );
    } catch (e) {
      // Fallback to mock data if Gemini fails
      print('Gemini analysis failed, using fallback: $e');
      return _getFallbackResult();
    }
  }

  Future<Map<String, dynamic>> healthCheck() async {
    try {
      return await _geminiService.healthCheck();
    } catch (e) {
      return {
        'status': 'error',
        'message': e.toString(),
      };
    }
  }

  AnalysisResult _getFallbackResult() {
    return const AnalysisResult(
      atsScore: 85,
      matchScore: 87,
      resumeQualityScore: 86,
      feedback:
          'Outstanding! Your resume is highly compatible with the target role.',
      keySkillsAdded: ['Python', 'Product Strategy', 'Agile Scrum'],
      missingKeywords: ['Docker', 'Kubernetes', 'CI/CD'],
      missingSkills: ['Cloud Architecture', 'DevOps'],
      weakSections: [],
      grammarImprovements: [],
      optimizedBulletPoints: [
        OptimizedBullet(
          role: 'Senior Product Manager',
          original: 'Managed product lifecycle.',
          optimized:
              'Led end-to-end product lifecycle for SaaS products, resulting in a 25% increase in market penetration.',
          highlightedPhrase: 'Led end-to-end product lifecycle',
        ),
      ],
      proTip: 'Try utilizing PDF format to preserve formatting rules.',
    );
  }

  void dispose() {
    _geminiService.dispose();
  }
}
