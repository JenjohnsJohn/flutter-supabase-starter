import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_supabase_starter/main.dart';

void main() {
  testWidgets('a fake connection provides the status', (tester) async {
    await tester.pumpWidget(Bootstrap(status: Future.value('Connected')));
    await tester.pumpAndSettle();
    expect(find.text('Connected'), findsOneWidget);
  });
  testWidgets('private details stay out of the error screen', (tester) async {
    final status = Future<String>.delayed(const Duration(seconds: 1), () => throw StateError('details'));
    await tester.pumpWidget(Bootstrap(status: status));
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    expect(find.text('Configuration unavailable'), findsOneWidget);
  });
}
