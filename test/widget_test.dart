import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:grade_tracker/main.dart';
import 'package:grade_tracker/providers/subject_provider.dart';

void main() {
  testWidgets('App renders without crashing', (WidgetTester tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => SubjectProvider(),
        child: const GradeTrackerApp(),
      ),
    );
    // Verify the AppBar title for the first tab is shown.
    expect(find.text('Add Subject'), findsOneWidget);
  });
}
