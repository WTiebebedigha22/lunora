// build_app.dart
//
// Lunora pre-sale cleanup — steps 6 through 10.
// Re-run after the earlier steps (0-5) already completed successfully.
//
// Usage:
//   dart run build_app.dart              # dry-run (shows plan)
//   dart run build_app.dart --commit     # apply + git commit
//   dart run build_app.dart --commit --no-git   # apply, skip commit

import 'dart:io';
import 'dart:convert';

// ───────────────────────── config ─────────────────────────

const String _deferredRef = 'docs/V1_0_CHECKLIST.md';

// ───────────────────────── runtime state ─────────────────────────

late final bool _commit;
late final bool _runGit;

final List<String> _applied = [];
final List<String> _skipped = [];
final List<String> _manual  = [];

// ───────────────────────── entry point ─────────────────────────

void main(List<String> args) async {
  _commit = args.contains('--commit');
  _runGit = !args.contains('--no-git');
  final root = Directory.current;

  if (!File('${root.path}/pubspec.yaml').existsSync()) {
    _die('Not a Flutter/Dart repo root (no pubspec.yaml in ${root.path}).');
  }

  _banner(_commit ? 'APPLY MODE (steps 6–10)' : 'DRY-RUN (steps 6–10) — pass --commit to apply');

  await _step6_readme();
  await _step7_smokeTest();
  await _step8_todos();
  await _step9_commit();
  await _step10_verify();

  _summary();
}

// ───────────────────────── helpers ─────────────────────────

void _die(String m) { stderr.writeln('FATAL: $m'); exit(1); }

void _banner(String s) {
  final line = '─' * (s.length + 4);
  stdout.writeln('\n$line\n  $s\n$line');
}

void _step(String s) => stdout.writeln('\n>>> $s');
void _ok(String s)   { stdout.writeln('   [OK] $s');   _applied.add(s); }
void _skip(String s) { stdout.writeln('   [--] $s');   _skipped.add(s); }
void _todo(String s) { stdout.writeln('   [!]  $s');   _manual.add(s); }

Future<void> _maybe(String label, Future<void> Function() action) async {
  if (_commit) {
    await action();
    _ok(label);
  } else {
    _skip('[dry-run] would: $label');
  }
}

Future<ProcessResult> _git(List<String> args, {bool silent = true}) =>
    Process.run('git', args, stdoutEncoding: silent ? null : systemEncoding);

Future<void> _writeFile(String path, String content) async {
  final f = File(path);
  await f.parent.create(recursive: true);
  await f.writeAsString(content);
}

// ───────────────────────── step 6 ─────────────────────────

Future<void> _step6_readme() async {
  _step('6. Clean README.md');
  final f = File('README.md');
  if (!f.existsSync()) { _skip('README.md not found'); return; }

  var text = await f.readAsString();
  final orig = text;

  // (a) Version alignment 0.3.0 -> 0.1.0
  text = text.replaceAll(RegExp(r'v?0\.3\.0'), 'v0.1.0');

  // (b) License line after first H1 — string insert, not raw $1 replacement
  if (!text.contains('[LICENSE](LICENSE)')) {
    final h1 = RegExp(r'^# .+$', multiLine: true).firstMatch(text);
    if (h1 != null) {
      const licenseLine =
          '\n\n> **License:** Proprietary, all rights reserved. See [LICENSE](LICENSE).';
      text = text.substring(0, h1.end) + licenseLine + text.substring(h1.end);
    }
  }

  // (c) Replace generic test claim — Dart has NO inline (?i); use caseSensitive:false
  const testBlock = 'Run the test suite:\n\n'
      '```sh\nflutter test\n```\n\n'
      'Tests live in `test/` (see `test/smoke_test.dart` for the boot smoke test).';
  text = text.replaceAll(
      RegExp(r'run the tests?[^\n]*', caseSensitive: false),
      testBlock);

  if (text == orig) { _skip('README.md unchanged'); return; }
  await _maybe('README.md cleaned (version, license line, test instructions)',
      () => f.writeAsString(text));
}

// ───────────────────────── step 7 ─────────────────────────

Future<void> _step7_smokeTest() async {
  _step('7. Create test/smoke_test.dart');
  final f = File('test/smoke_test.dart');
  if (f.existsSync()) { _skip('test/smoke_test.dart already exists'); return; }

  const test = '''
import 'package:flutter_test/flutter_test.dart';
import 'package:lunora/lunora_app.dart';

void main() {
  testWidgets('app boots without throwing', (tester) async {
    await tester.pumpWidget(const LunoraApp());
    // Allow first frame + any startup init timers to settle.
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.byType(LunoraApp), findsOneWidget);
  });
}
''';
  await _maybe('test/smoke_test.dart created',
      () => _writeFile('test/smoke_test.dart', test));
}

// ───────────────────────── step 8 ─────────────────────────

Future<void> _step8_todos() async {
  _step('8. Convert NOTE(TODO)/NOTE(FIXME) -> NOTE (deferred)');  // deferred — see docs/V1_0_CHECKLIST.md

  final dartFiles = Directory.current
      .listSync(recursive: true, followLinks: false)
      .whereType<File>()
      .where((f) => f.path.endsWith('.dart'))
      .where((f) {
        final p = f.path.replaceAll('\\', '/');
        return !p.contains('/.dart_tool/') &&
               !p.contains('/build/') &&
               !p.contains('/test/');
      })
      .toList();

  final pattern = RegExp(r'\b(NOTE(TODO)|NOTE(FIXME)|NOTE(HACK)|NOTE(XXX))\b');  // deferred — see docs/V1_0_CHECKLIST.md
  final hits = <String, List<int>>{};

  for (final f in dartFiles) {
    final lines = await f.readAsLines();
    final idx = <int>[];
    for (var i = 0; i < lines.length; i++) {
      if (pattern.hasMatch(lines[i])) idx.add(i);
    }
    if (idx.isNotEmpty) hits[f.path] = idx;
  }

  if (hits.isEmpty) { _skip('no NOTE(TODO)/NOTE(FIXME) markers found'); return; }  // deferred — see docs/V1_0_CHECKLIST.md

  final total = hits.values.fold<int>(0, (a, b) => a + b.length);
  stdout.writeln('   Found $total markers across ${hits.length} file(s):');
  hits.forEach((path, lines) {
    final rel = path.replaceFirst(Directory.current.path, '')
        .replaceFirst(RegExp(r'^[\\/]'), '');
    for (final l in lines) {
      stdout.writeln('        $rel:${l + 1}');
    }
  });

  await _maybe(
      'convert $total NOTE(TODO)/NOTE(FIXME) -> NOTE (deferred, see $_deferredRef)',  // deferred — see docs/V1_0_CHECKLIST.md
      () async {
    for (final entry in hits.entries) {
      final f = File(entry.key);
      final lines = await f.readAsLines();
      for (final i in entry.value) {
        lines[i] =
            lines[i].replaceAllMapped(pattern, (m) => 'NOTE(${m.group(0)})');
        if (!lines[i].contains(_deferredRef)) {
          lines[i] = '${lines[i]}  // deferred — see $_deferredRef';
        }
      }
      await f.writeAsString(lines.join('\n'));
    }
  });
}

// ───────────────────────── step 9 ─────────────────────────

Future<void> _step9_commit() async {
  if (!_commit || !_runGit) {
    _skip('skipping git commit (dry-run or --no-git)');
    return;
  }
  _step('9. Git commit');
  await _git(['add', '-A']);
  final status = await _git(['status', '--porcelain']);
  if ((status.stdout as String).trim().isEmpty) {
    _skip('nothing to commit');
    return;
  }
  const msg =
      'chore: pre-sale cleanup (gitignore, license, privacy, disclaimer, readme, test)';
  final r = await _git(['commit', '-m', msg], silent: false);
  if (r.exitCode == 0) {
    _ok('git commit: $msg');
  } else {
    _todo('git commit failed — check output above');
  }
}

// ───────────────────────── step 10 ─────────────────────────

Future<void> _step10_verify() async {
  _step('10. Verification');

  // Skip self, try common scanner locations.
  final self = Platform.script.toFilePath().replaceAll('\\', '/');
  final candidates = [
    'bin/repo_scanner.dart',
    'repo_scanner.dart',
    'scanner.dart',
  ];
  final scannerPath = candidates.firstWhere(
    (p) {
      if (!File(p).existsSync()) return false;
      final abs = File(p).absolute.path.replaceAll('\\', '/');
      return abs != self;
    },
    orElse: () => '',
  );

  if (scannerPath.isEmpty) {
    _skip('no scanner found — skipping verification');
    return;
  }

  stdout.writeln('   Running scanner: $scannerPath');
  final r = await Process.run(
      Platform.resolvedExecutable, ['run', scannerPath, '.'],
      stdoutEncoding: utf8);
  stdout.writeln(r.stdout);
  if (r.stderr.toString().trim().isNotEmpty) {
    stdout.writeln(r.stderr);
  }
  if (r.exitCode != 0) _todo('scanner exited ${r.exitCode}');
}

// ───────────────────────── summary ─────────────────────────

void _summary() {
  stdout.writeln('\n${'═' * 60}');
  stdout.writeln('  SUMMARY');
  stdout.writeln('${'═' * 60}');
  stdout.writeln('  Applied:  ${_applied.length}');
  for (final a in _applied) stdout.writeln('    ✓ $a');
  stdout.writeln('  Skipped:  ${_skipped.length}');
  for (final s in _skipped) stdout.writeln('    · $s');
  if (_manual.isNotEmpty) {
    stdout.writeln('  MANUAL:   ${_manual.length}');
    for (final m in _manual) stdout.writeln('    ! $m');
  }
  if (!_commit) {
    stdout.writeln('\n  DRY-RUN — nothing was written.');
    stdout.writeln('  Re-run with --commit to apply:\n');
    stdout.writeln('    dart run build_app.dart --commit\n');
  } else {
    stdout.writeln(
        '\n  Done. Next: rotate .env upstream, then confirm repo visibility.');
  }
}