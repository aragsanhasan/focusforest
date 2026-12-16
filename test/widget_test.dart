import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:focusforest/app.dart';
import 'package:focusforest/config.dart';
import 'package:focusforest/data/local_store.dart';
import 'package:focusforest/data/repository.dart';
import 'package:focusforest/state/app_state.dart';

void main() {
  testWidgets('app loads and shows the dashboard and list', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final state = AppState(Repository(LocalStore()));
    await state.load();
    await tester.pumpWidget(App(state: state));
    expect(find.text(appName), findsOneWidget);
    expect(find.text('Insights'), findsOneWidget);
    await tester.tap(find.text(plural));
    await tester.pumpAndSettle();
    expect(find.text('Search'), findsOneWidget);
  });
}
