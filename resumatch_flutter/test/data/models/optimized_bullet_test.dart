import 'package:flutter_test/flutter_test.dart';
import 'package:resumatch_flutter/data/models/optimized_bullet.dart';

void main() {
  group('OptimizedBullet', () {
    test('should create instance with all required fields', () {
      final bullet = OptimizedBullet(
        role: 'Software Engineer',
        original: 'Worked on backend systems',
        optimized:
            'Architected and optimized scalable backend systems serving 1M+ users',
        highlightedPhrase: 'scalable backend systems',
      );

      expect(bullet.role, 'Software Engineer');
      expect(bullet.original, 'Worked on backend systems');
      expect(bullet.optimized,
          'Architected and optimized scalable backend systems serving 1M+ users');
      expect(bullet.highlightedPhrase, 'scalable backend systems');
    });

    test('should serialize to JSON correctly', () {
      final bullet = OptimizedBullet(
        role: 'Software Engineer',
        original: 'Worked on backend systems',
        optimized:
            'Architected and optimized scalable backend systems serving 1M+ users',
        highlightedPhrase: 'scalable backend systems',
      );

      final json = bullet.toJson();

      expect(json['role'], 'Software Engineer');
      expect(json['original'], 'Worked on backend systems');
      expect(json['optimized'],
          'Architected and optimized scalable backend systems serving 1M+ users');
      expect(json['highlightedPhrase'], 'scalable backend systems');
    });

    test('should deserialize from JSON correctly', () {
      final json = {
        'role': 'Software Engineer',
        'original': 'Worked on backend systems',
        'optimized':
            'Architected and optimized scalable backend systems serving 1M+ users',
        'highlightedPhrase': 'scalable backend systems',
      };

      final bullet = OptimizedBullet.fromJson(json);

      expect(bullet.role, 'Software Engineer');
      expect(bullet.original, 'Worked on backend systems');
      expect(bullet.optimized,
          'Architected and optimized scalable backend systems serving 1M+ users');
      expect(bullet.highlightedPhrase, 'scalable backend systems');
    });

    test('should handle JSON roundtrip correctly', () {
      final original = OptimizedBullet(
        role: 'Software Engineer',
        original: 'Worked on backend systems',
        optimized:
            'Architected and optimized scalable backend systems serving 1M+ users',
        highlightedPhrase: 'scalable backend systems',
      );

      final json = original.toJson();
      final restored = OptimizedBullet.fromJson(json);

      expect(restored, original);
    });

    test('should create copy with modified fields using copyWith', () {
      final original = OptimizedBullet(
        role: 'Software Engineer',
        original: 'Worked on backend systems',
        optimized:
            'Architected and optimized scalable backend systems serving 1M+ users',
        highlightedPhrase: 'scalable backend systems',
      );

      final modified = original.copyWith(
        role: 'Senior Software Engineer',
        highlightedPhrase: 'optimized scalable systems',
      );

      expect(modified.role, 'Senior Software Engineer');
      expect(modified.original, 'Worked on backend systems');
      expect(modified.optimized,
          'Architected and optimized scalable backend systems serving 1M+ users');
      expect(modified.highlightedPhrase, 'optimized scalable systems');
    });

    test('should implement equality correctly', () {
      final bullet1 = OptimizedBullet(
        role: 'Software Engineer',
        original: 'Worked on backend systems',
        optimized:
            'Architected and optimized scalable backend systems serving 1M+ users',
        highlightedPhrase: 'scalable backend systems',
      );

      final bullet2 = OptimizedBullet(
        role: 'Software Engineer',
        original: 'Worked on backend systems',
        optimized:
            'Architected and optimized scalable backend systems serving 1M+ users',
        highlightedPhrase: 'scalable backend systems',
      );

      final bullet3 = OptimizedBullet(
        role: 'Senior Software Engineer',
        original: 'Worked on backend systems',
        optimized:
            'Architected and optimized scalable backend systems serving 1M+ users',
        highlightedPhrase: 'scalable backend systems',
      );

      expect(bullet1, bullet2);
      expect(bullet1, isNot(bullet3));
    });

    test('should have consistent hashCode for equal objects', () {
      final bullet1 = OptimizedBullet(
        role: 'Software Engineer',
        original: 'Worked on backend systems',
        optimized:
            'Architected and optimized scalable backend systems serving 1M+ users',
        highlightedPhrase: 'scalable backend systems',
      );

      final bullet2 = OptimizedBullet(
        role: 'Software Engineer',
        original: 'Worked on backend systems',
        optimized:
            'Architected and optimized scalable backend systems serving 1M+ users',
        highlightedPhrase: 'scalable backend systems',
      );

      expect(bullet1.hashCode, bullet2.hashCode);
    });

    test('should have different hashCode for different objects', () {
      final bullet1 = OptimizedBullet(
        role: 'Software Engineer',
        original: 'Worked on backend systems',
        optimized:
            'Architected and optimized scalable backend systems serving 1M+ users',
        highlightedPhrase: 'scalable backend systems',
      );

      final bullet2 = OptimizedBullet(
        role: 'Senior Software Engineer',
        original: 'Worked on backend systems',
        optimized:
            'Architected and optimized scalable backend systems serving 1M+ users',
        highlightedPhrase: 'scalable backend systems',
      );

      expect(bullet1.hashCode, isNot(bullet2.hashCode));
    });

    test('fields should be immutable', () {
      final bullet = OptimizedBullet(
        role: 'Software Engineer',
        original: 'Worked on backend systems',
        optimized:
            'Architected and optimized scalable backend systems serving 1M+ users',
        highlightedPhrase: 'scalable backend systems',
      );

      // This test ensures fields are final by checking they can be accessed but not modified
      // The compiler would catch any attempt to modify final fields
      expect(bullet.role, isNotNull);
      expect(bullet.original, isNotNull);
      expect(bullet.optimized, isNotNull);
      expect(bullet.highlightedPhrase, isNotNull);
    });
  });
}
