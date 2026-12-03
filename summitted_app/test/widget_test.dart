import 'dart:ui';
import 'package:flutter_test/flutter_test.dart';
import 'package:summitted_app/main.dart';
import 'package:summitted_app/models/summit_data.dart';

void main() {
  testWidgets('SummitTED native app renders cleanly at 360x780 phone viewport across all tabs', (tester) async {
    tester.view.physicalSize = const Size(360, 780);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const SummitTEDApp());
    await tester.pumpAndSettle();

    expect(find.text('SummitTED 2026'), findsOneWidget);
    expect(find.text('SERTİFİKA 0/4'), findsOneWidget);

    // Navigate through every bottom tab + academy screen at 360px phone width
    for (final label in ['EŞLEŞ', 'QR OKUT', 'MP (2)', 'KARTIM', 'AKIŞ']) {
      await tester.tap(find.text(label));
      await tester.pumpAndSettle();
    }

    await tester.tap(find.text('SERTİFİKA 0/4'));
    await tester.pumpAndSettle();
    expect(find.text('GENÇ LİDERLER AKADEMİSİ'), findsOneWidget);
  });

  testWidgets('SummitTED certification & ERU/EFS joint session assertions', (tester) async {
    final store = SummitStore();
    await tester.pumpWidget(SummitTEDApp(store: store));
    expect(store.isRedZoneCertified, isFalse);

    expect(
      SummitStore.sessions.any((s) => s.id == 'ses-eru-efs' && s.start == '11:00' && s.end == '12:00'),
      isTrue,
    );

    for (final m in SummitStore.academyModules) {
      store.completeModule(m.id);
    }
    final err = store.issueRedZoneCertificate(
      project: 'TÜBİTAK Destekli Veri Analizi Projesi',
      role: 'ERU Komite Koordinatörü',
      career: 'active_internship',
    );
    expect(err, isNull);
    expect(store.isRedZoneCertified, isTrue);
    expect(store.certificateId, startsWith('SMTED-KZ-'));

    await tester.pump();
    expect(find.text('KIRMIZI ZON'), findsOneWidget);
  });
}
