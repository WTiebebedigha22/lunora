import 'package:flutter_test/flutter_test.dart';
import 'package:lunora/lunora_app.dart';

void main() {
  testWidgets('app boots without throwing', (tester) async {
    await tester.pumpWidget(const LunoraApp());
    // Allow first frame + any startup init timers to settle.
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.byType(LunoraApp), findsOneWidget);
  });
}
