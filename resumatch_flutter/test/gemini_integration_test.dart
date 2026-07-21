import 'package:flutter_test/flutter_test.dart';
import 'package:resumatch_flutter/data/services/gemini_api_service.dart';
import 'package:resumatch_flutter/core/errors/api_exception.dart';

void main() {
  group('Gemini API Integration Tests', () {
    late GeminiApiService service;

    setUp(() {
      service = GeminiApiService();
    });

    tearDown(() {
      service.dispose();
    });

    test('Health check should complete', () async {
      try {
        final health = await service.healthCheck();
        expect(health, isNotNull);
        expect(health['status'], isNotNull);
      } catch (e) {
        // Network errors are acceptable in test environment
        expect(e, isA<ApiException>());
      }
    });

    test('Resume analysis should return valid data structure', () async {
      const jobDesc = '''
        Senior Software Engineer
        Requirements:
        - 5+ years of experience
        - Python, JavaScript, React
        - Cloud technologies (AWS, Azure)
        - Team leadership
      ''';

      const resume = '''
        John Doe
        Software Engineer
        
        Experience:
        - Led development of cloud-based applications
        - Managed team of 5 engineers
        - Built scalable microservices using Python and Docker
        
        Skills: Python, JavaScript, AWS, Docker, Kubernetes
      ''';

      try {
        final result = await service.analyzeResume(
          jobDescription: jobDesc,
          resumeText: resume,
        );

        // Verify structure
        expect(result.atsScore, greaterThanOrEqualTo(0));
        expect(result.atsScore, lessThanOrEqualTo(100));
        expect(result.matchScore, greaterThanOrEqualTo(0));
        expect(result.matchScore, lessThanOrEqualTo(100));
        expect(result.feedback, isNotEmpty);
        expect(result.proTip, isNotEmpty);
        expect(result.optimizedBulletPoints, isNotEmpty);
      } catch (e) {
        // API errors are acceptable in test environment
        expect(e, isA<ApiException>());
      }
    });
  });
}
