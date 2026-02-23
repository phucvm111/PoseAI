import 'package:flutter_test/flutter_test.dart';
import 'package:pose_ai/app/app.dart';

void main() {
  testWidgets('App builds', (WidgetTester tester) async {
    await tester.pumpWidget(const PoseAiApp());
    expect(find.byType(PoseAiApp), findsOneWidget);
  });
}
