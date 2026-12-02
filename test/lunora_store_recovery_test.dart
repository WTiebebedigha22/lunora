import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'package:lunora/core/storage/lunora_store.dart';
import 'package:lunora/shared/models/lunora_state.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late Directory directory;

  setUp(() async {
    directory = await Directory.systemTemp.createTemp('lunora-storage-test-');
    await LunoraStore.init(path: directory.path);
  });

  tearDown(() async {
    await Hive.close();
    if (await directory.exists()) {
      await directory.delete(recursive: true);
    }
  });

  test('unreadable state is preserved and cannot be overwritten', () async {
    final box = Hive.box('lunora');
    await box.put('state_v1', {
      'cycles': [
        {'id': 42}
      ],
    });

    final loaded = LunoraStore.load();

    expect(loaded.cycles, isEmpty);
    expect(LunoraStore.requiresRecovery, isTrue);
    expect(LunoraStore.recoveryError, isNotNull);
    expect(box.get('state_v1'), isNotNull);

    await expectLater(
      LunoraStore.save(LunoraState.empty()),
      throwsStateError,
    );

    await LunoraStore.startFreshPreservingRecoveryCopy();

    expect(LunoraStore.requiresRecovery, isFalse);
    expect(box.get('state_v1'), isNull);

    final recoveryKeys = box.keys
        .where((key) => key.toString().startsWith('recovery_state_'))
        .toList();
    expect(recoveryKeys, hasLength(1));
    final recoveryCopy = box.get(recoveryKeys.single) as Map;
    expect(recoveryCopy['rawState'], isA<Map>());
    expect(recoveryCopy['savedAt'], isA<String>());
  });
}
