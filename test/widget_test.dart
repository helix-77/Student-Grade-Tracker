import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:student_grade_tracker/main.dart';

void main() {
  testWidgets('App boots up and compiles successfully', (WidgetTester tester) async {
    // Mock SharedPreferences initial values for the test environment
    SharedPreferences.setMockInitialValues({});

    // Build our app and trigger a frame.
    await tester.pumpWidget(const StudentGradeTrackerApp());

    // Allow async load to complete and trigger a frame rebuild
    await tester.pumpAndSettle();

    // Verify that the title is rendered.
    expect(find.text('Subject Grade List'), findsOneWidget);
  });
}
