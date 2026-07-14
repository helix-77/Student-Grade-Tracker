import 'package:flutter_test/flutter_test.dart';
import 'package:student_grade_tracker/models/subject.dart';

void main() {
  group('Subject Model Tests', () {
    test('Initialization works and mark getter returns correct value', () {
      final subject = Subject(name: 'Math', mark: 85);
      expect(subject.name, 'Math');
      expect(subject.mark, 85);
    });

    test('Throws assertion error if mark is less than 0 or greater than 100', () {
      expect(() => Subject(name: 'Negative', mark: -1), throwsAssertionError);
      expect(() => Subject(name: 'Overflow', mark: 101), throwsAssertionError);
    });

    group('Grade Calculation Thresholds', () {
      test('Grade is A if mark is >= 80', () {
        expect(Subject(name: 'Subject A1', mark: 80).grade, 'A');
        expect(Subject(name: 'Subject A2', mark: 95).grade, 'A');
        expect(Subject(name: 'Subject A3', mark: 100).grade, 'A');
      });

      test('Grade is B if mark is >= 65 and < 80', () {
        expect(Subject(name: 'Subject B1', mark: 65).grade, 'B');
        expect(Subject(name: 'Subject B2', mark: 70).grade, 'B');
        expect(Subject(name: 'Subject B3', mark: 79).grade, 'B');
      });

      test('Grade is C if mark is >= 50 and < 65', () {
        expect(Subject(name: 'Subject C1', mark: 50).grade, 'C');
        expect(Subject(name: 'Subject C2', mark: 58).grade, 'C');
        expect(Subject(name: 'Subject C3', mark: 64).grade, 'C');
      });

      test('Grade is F if mark is < 50', () {
        expect(Subject(name: 'Subject F1', mark: 0).grade, 'F');
        expect(Subject(name: 'Subject F2', mark: 25).grade, 'F');
        expect(Subject(name: 'Subject F3', mark: 49).grade, 'F');
      });
    });

    group('JSON Serialization', () {
      test('toJson() converts correctly', () {
        final subject = Subject(name: 'Science', mark: 75);
        final json = subject.toJson();
        expect(json, {
          'name': 'Science',
          'mark': 75,
        });
      });

      test('fromJson() parses correctly', () {
        final json = {'name': 'English', 'mark': 90};
        final subject = Subject.fromJson(json);
        expect(subject.name, 'English');
        expect(subject.mark, 90);
        expect(subject.grade, 'A');
      });
    });
  });
}
