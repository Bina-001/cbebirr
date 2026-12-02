import 'package:cbebirrbybr7/main.dart';
import 'package:cbebirrbybr7/state/app_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Home renders and Send Money opens form', (tester) async {
    tester.view.physicalSize = const Size(1080, 2200);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const MyApp());
    await tester.pump();

    expect(find.text('CBEBirr'), findsOneWidget);
    expect(find.text('Send Money'), findsOneWidget);

    await tester.tap(find.text('Send Money'));
    await tester.pumpAndSettle();
    expect(find.text('Confirm'), findsOneWidget);

    // Dispose the tree so carousel/typewriter timers are cancelled.
    await tester.pumpWidget(const SizedBox());
  });

  test('record() updates balance', () {
    final s = AppState.instance..resetDemo();
    final before = s.balance;
    s.record(
      title: 'Send Money',
      detail: '0911223344',
      amount: 100,
      isDebit: true,
      affectsBalance: true,
    );
    expect(s.balance, before - 100);
  });
}
