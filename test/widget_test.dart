import 'package:flashcard_app/main.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('ジャンル一覧画面が表示される', (tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: MyApp(),
      ),
    );

    expect(find.text('ジャンル一覧'), findsOneWidget);
    expect(find.text('英単語'), findsOneWidget);
    expect(find.text('世界史'), findsOneWidget);
    expect(find.text('情報'), findsOneWidget);
  });
}
