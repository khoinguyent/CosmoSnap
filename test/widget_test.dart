import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_ce_flutter/hive_ce_flutter.dart';

import 'package:cosmosnap/core/storage/profile_repository.dart';
import 'package:cosmosnap/main.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    Hive.init('./test_hive');
    await ProfileRepository().init();
  });

  tearDown(() async {
    await Hive.close();
  });

  testWidgets('CosmoSnap home screen loads', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: CosmoSnapApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('CosmoSnap'), findsOneWidget);
    expect(find.text('Star Map'), findsOneWidget);
  });
}
