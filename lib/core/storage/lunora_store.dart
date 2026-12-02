import 'package:hive_flutter/hive_flutter.dart';
import '../../shared/models/lunora_state.dart';

class LunoraStore {
  static const String _boxName = 'lunora';
  static const String _key = 'state_v1';
  static const String _recoveryKeyPrefix = 'recovery_state_';

  static Box? _box;
  static String? _loadError;

  static bool get requiresRecovery => _loadError != null;
  static bool get canPreserveRecoveryCopy => _box != null && _loadError != null;
  static String? get recoveryError => _loadError;

  static Future<void> init({String? path}) async {
    _loadError = null;
    try {
      if (path == null) {
        await Hive.initFlutter();
      } else {
        Hive.init(path);
      }
      _box = await Hive.openBox(_boxName);
    } catch (error) {
      _box = null;
      _loadError =
          'Lunora could not open its local storage (${error.runtimeType}). No saved data has been intentionally cleared. Do not uninstall the app or clear its storage.';
    }
  }

  static LunoraState load() {
    final box = _box;
    if (box == null) return LunoraState.empty();

    final raw = box.get(_key);
    if (raw == null) {
      _loadError = null;
      return LunoraState.empty();
    }

    if (raw is! Map) {
      _loadError =
          'Lunora found saved data in an unexpected format. Your original data has been left untouched.';
      return LunoraState.empty();
    }

    try {
      final state = LunoraState.fromMap(Map<dynamic, dynamic>.from(raw));
      _loadError = null;
      return state;
    } catch (error) {
      _loadError =
          'Lunora could not safely read the saved data (${error.runtimeType}). The original data has been left untouched.';
      return LunoraState.empty();
    }
  }

  static Future<void> save(LunoraState state) async {
    final box = _box;
    if (box == null) return;
    if (_loadError != null) {
      throw StateError(
        'Saving is disabled until the saved Lunora data is recovered or a fresh profile is explicitly started.',
      );
    }
    await box.put(_key, state.toMap());
  }

  /// Moves the unreadable payload to a separate Hive key before allowing a
  /// fresh profile. The original is never deleted unless the recovery copy
  /// has been written successfully.
  static Future<void> startFreshPreservingRecoveryCopy() async {
    final box = _box;
    if (box == null) {
      throw StateError('Lunora storage has not been initialized.');
    }
    if (_loadError == null) {
      throw StateError('No storage recovery is currently required.');
    }

    final raw = box.get(_key);
    if (raw == null) {
      _loadError = null;
      return;
    }

    final recoveryKey =
        '$_recoveryKeyPrefix${DateTime.now().microsecondsSinceEpoch}';
    await box.put(recoveryKey, {
      'savedAt': DateTime.now().toIso8601String(),
      'rawState': raw,
    });
    await box.delete(_key);
    _loadError = null;
  }

  static Future<void> clear() async {
    final box = _box;
    if (box == null) return;
    if (_loadError != null) {
      throw StateError(
        'Cannot clear unreadable data without first preserving a recovery copy.',
      );
    }
    await box.clear();
  }
}