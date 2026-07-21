import 'package:flutter_test/flutter_test.dart';
import 'package:resumatch_flutter/data/models/analysis_result.dart';
import 'package:resumatch_flutter/data/models/optimized_bullet.dart';

void main() {
  group('AnalysisResult', () {
    test('should create instance with all required fields', () {
      final result = AnalysisResult(
        atsScore: 85,
        matchScore: 87,
        resumeQualityScore: 90,
        feedback: 'Great resume overall',
        proTip: 'Consider adding more metrics',
        keySkillsAdded: ['Python', 'AWS'],
        missingKeywords: ['Docker'],
        missingSkills: ['Kubernetes'],
        weakSections: [],
        grammarImprovements: [],
        optimizedBulletPoints: [],
      );

      expect(result.atsScore, 85);
      expect(result.matchScore, 87);
      expect(result.resumeQualityScore, 90);
      expect(result.feedback, 'Great resume overall');
      expect(result.proTip, 'Consider adding more metrics');
      expect(result.keySkillsAdded, ['Python', 'AWS']);
      expect(result.missingKeywords, ['Docker']);
      expect(result.missingSkills, ['Kubernetes']);
    });

    test('should serialize to JSON correctly', () {
      final result = AnalysisResult(
        atsScore: 85,
        matchScore: 87,
        resumeQualityScore: 90,
        feedback: 'Great resume overall',
        proTip: 'Consider adding more metrics',
        keySkillsAdded: ['Python', 'AWS'],
        missingKeywords: ['Docker'],
        missingSkills: ['Kubernetes'],
        weakSections: [],
        grammarImprovements: [],
        optimizedBulletPoints: [],
      );

      final json = result.toJson();

      expect(json['atsScore'], 85);
      expect(json['matchScore'], 87);
      expect(json['resumeQualityScore'], 90);
      expect(json['feedback'], 'Great resume overall');
      expect(json['proTip'], 'Consider adding more metrics');
      expect(json['keySkillsAdded'], ['Python', 'AWS']);
      expect(json['missingKeywords'], ['Docker']);
      expect(json['missingSkills'], ['Kubernetes']);
      expect(json['weakSections'], []);
      expect(json['grammarImprovements'], []);
      expect(json['optimizedBulletPoints'], []);
    });

    test('should deserialize from JSON correctly', () {
      final json = {
        'atsScore': 85,
        'matchScore': 87,
        'resumeQualityScore': 90,
        'feedback': 'Great resume overall',
        'proTip': 'Consider adding more metrics',
        'keySkillsAdded': ['Python', 'AWS'],
        'missingKeywords': ['Docker'],
        'missingSkills': ['Kubernetes'],
        'weakSections': [],
        'grammarImprovements': [],
        'optimizedBulletPoints': [],
      };

      final result = AnalysisResult.fromJson(json);

      expect(result.atsScore, 85);
      expect(result.matchScore, 87);
      expect(result.resumeQualityScore, 90);
      expect(result.feedback, 'Great resume overall');
      expect(result.proTip, 'Consider adding more metrics');
      expect(result.keySkillsAdded, ['Python', 'AWS']);
      expect(result.missingKeywords, ['Docker']);
      expect(result.missingSkills, ['Kubernetes']);
    });

    test('should handle JSON roundtrip correctly', () {
      final original = AnalysisResult(
        atsScore: 85,
        matchScore: 87,
        resumeQualityScore: 90,
        feedback: 'Great resume overall',
        proTip: 'Consider adding more metrics',
        keySkillsAdded: ['Python', 'AWS'],
        missingKeywords: ['Docker'],
        missingSkills: ['Kubernetes'],
        weakSections: [],
        grammarImprovements: [],
        optimizedBulletPoints: [],
      );

      final json = original.toJson();
      final restored = AnalysisResult.fromJson(json);

      expect(restored, original);
    });

    test('should implement equality correctly', () {
      final result1 = AnalysisResult(
        atsScore: 85,
        matchScore: 87,
        resumeQualityScore: 90,
        feedback: 'Great resume overall',
        proTip: 'Consider adding more metrics',
        keySkillsAdded: ['Python', 'AWS'],
        missingKeywords: ['Docker'],
        missingSkills: ['Kubernetes'],
        weakSections: [],
        grammarImprovements: [],
        optimizedBulletPoints: [],
      );

      final result2 = AnalysisResult(
        atsScore: 85,
        matchScore: 87,
        resumeQualityScore: 90,
        feedback: 'Great resume overall',
        proTip: 'Consider adding more metrics',
        keySkillsAdded: ['Python', 'AWS'],
        missingKeywords: ['Docker'],
        missingSkills: ['Kubernetes'],
        weakSections: [],
        grammarImprovements: [],
        optimizedBulletPoints: [],
      );

      final result3 = AnalysisResult(
        atsScore: 80,
        matchScore: 87,
        resumeQualityScore: 90,
        feedback: 'Great resume overall',
        proTip: 'Consider adding more metrics',
        keySkillsAdded: ['Python', 'AWS'],
        missingKeywords: ['Docker'],
        missingSkills: ['Kubernetes'],
        weakSections: [],
        grammarImprovements: [],
        optimizedBulletPoints: [],
      );

      expect(result1, result2);
      expect(result1, isNot(result3));
    });

    test('should have consistent hashCode for equal objects', () {
      final result1 = AnalysisResult(
        atsScore: 85,
        matchScore: 87,
        resumeQualityScore: 90,
        feedback: 'Great resume overall',
        proTip: 'Consider adding more metrics',
        keySkillsAdded: ['Python', 'AWS'],
        missingKeywords: ['Docker'],
        missingSkills: ['Kubernetes'],
        weakSections: [],
        grammarImprovements: [],
        optimizedBulletPoints: [],
      );

      final result2 = AnalysisResult(
        atsScore: 85,
        matchScore: 87,
        resumeQualityScore: 90,
        feedback: 'Great resume overall',
        proTip: 'Consider adding more metrics',
        keySkillsAdded: ['Python', 'AWS'],
        missingKeywords: ['Docker'],
        missingSkills: ['Kubernetes'],
        weakSections: [],
        grammarImprovements: [],
        optimizedBulletPoints: [],
      );

      expect(result1.hashCode, result2.hashCode);
    });

    test('should handle optimizedBulletPoints correctly', () {
      final bullets = [
        const OptimizedBullet(
          role: 'Software Engineer',
          original: 'Worked on backend',
          optimized: 'Architected scalable backend systems',
          highlightedPhrase: 'scalable backend',
        ),
      ];

      final result = AnalysisResult(
        atsScore: 85,
        matchScore: 87,
        resumeQualityScore: 90,
        feedback: 'Great resume overall',
        proTip: 'Consider adding more metrics',
        keySkillsAdded: ['Python', 'AWS'],
        missingKeywords: [],
        missingSkills: [],
        weakSections: [],
        grammarImprovements: [],
        optimizedBulletPoints: bullets,
      );

      expect(result.optimizedBulletPoints.length, 1);
      expect(result.optimizedBulletPoints[0].role, 'Software Engineer');
    });

    test('should deserialize with optimizedBulletPoints from JSON', () {
      final json = {
        'matchScore': 87,
        'feedback': 'Great resume overall',
        'proTip': 'Consider adding more metrics',
        'keySkillsAdded': ['Python', 'AWS'],
        'optimizedBulletPoints': [
          {
            'role': 'Software Engineer',
            'original': 'Worked on backend',
            'optimized': 'Architected scalable backend systems',
            'highlightedPhrase': 'scalable backend',
          }
        ],
      };

      final result = AnalysisResult.fromJson(json);

      expect(result.optimizedBulletPoints.length, 1);
      expect(result.optimizedBulletPoints[0].role, 'Software Engineer');
    });

    test('should provide backward compatibility with score getter', () {
      final result = AnalysisResult(
        atsScore: 85,
        matchScore: 87,
        resumeQualityScore: 90,
        feedback: 'Great resume overall',
        proTip: 'Consider adding more metrics',
        keySkillsAdded: [],
        missingKeywords: [],
        missingSkills: [],
        weakSections: [],
        grammarImprovements: [],
        optimizedBulletPoints: [],
      );

      expect(result.score, result.matchScore);
      expect(result.score, 87);
    });

    test('fields should be immutable', () {
      final result = AnalysisResult(
        atsScore: 85,
        matchScore: 87,
        resumeQualityScore: 90,
        feedback: 'Great resume overall',
        proTip: 'Consider adding more metrics',
        keySkillsAdded: ['Python', 'AWS'],
        missingKeywords: ['Docker'],
        missingSkills: ['Kubernetes'],
        weakSections: [],
        grammarImprovements: [],
        optimizedBulletPoints: [],
      );

      // This test ensures fields are final by checking they can be accessed but not modified
      // The compiler would catch any attempt to modify final fields
      expect(result.matchScore, isNotNull);
      expect(result.feedback, isNotNull);
      expect(result.keySkillsAdded, isNotNull);
      expect(result.optimizedBulletPoints, isNotNull);
      expect(result.proTip, isNotNull);
    });
  });
}
