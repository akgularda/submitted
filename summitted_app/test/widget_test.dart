import 'package:flutter_test/flutter_test.dart';
import 'package:summitted_app/main.dart';
import 'package:summitted_app/models/summit_data.dart';

void main() {
  testWidgets('SummitTED native app renders Home, Academy certification & ERU/EFS sessions', (tester) async {
    final store = SummitStore();
    await tester.pumpWidget(SummitTEDApp(store: store));

    expect(find.text('SummitTED 2026'), findsOneWidget);
    expect(find.text('SERTİFİKA 0/4'), findsOneWidget);
    expect(store.isRedZoneCertified, isFalse);

    // Verify joint ERU × EFS 1-hour session exists
    expect(
      SummitStore.sessions.any((s) => s.id == 'ses-eru-efs' && s.start == '11:00' && s.end == '12:00'),
      isTrue,
    );

    // Complete all 4 academy modules and certify for Red Zone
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
