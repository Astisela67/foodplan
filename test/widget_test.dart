import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:foodplan/main.dart';
import 'package:foodplan/state/app_state.dart';

void main() {
  testWidgets('Aplikasi langsung membuka halaman utama tanpa login', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    final state = await AppState.create();

    await tester.pumpWidget(
      ChangeNotifierProvider<AppState>.value(value: state, child: const FoodPlanApp()),
    );
    await tester.pump();

    expect(find.text('Masuk'), findsNothing);
    expect(find.text('Daftar'), findsNothing);
  });
}
