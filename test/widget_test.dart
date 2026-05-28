import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:echo_app/main.dart';
import 'package:echo_app/app_state.dart';

void main() {
  testWidgets('Echo app smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => AppState(),
        child: const EchoApp(),
      ),
    );
    expect(find.text('Echo'), findsOneWidget);
  });
}
