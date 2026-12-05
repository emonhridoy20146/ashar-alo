// Every permission key used by the app must exist in the MF catalog (CLAUDE.md §2.9, docs/02 §4).
// The catalog is docs/mf-permission-catalog.json (generated from docs/02-requirements.md §4, mirrored in field-api §4.17.1).
// Howlader keys never appear: a key without the `mf.` prefix fails the check.
import 'dart:convert';
import 'dart:io';

void main() {
  final catalog = (jsonDecode(File('docs/mf-permission-catalog.json').readAsStringSync()) as List).map((e) => (e as Map)['key'] as String).toSet();
  final problems = <String>[];
  var used = 0;
  final re = RegExp(r"'((?:mf\.)?[a-z]+(?:\.[a-zA-Z]+)+)'");
  for (final f in Directory('lib').listSync(recursive: true).whereType<File>().where((f) => f.path.endsWith('.dart'))) {
    final isPerm = f.path.endsWith('permission_service.dart');
    for (final (i, line) in f.readAsLinesSync().indexed) {
      if (isPerm && line.contains('static const') && line.contains('= \'')) {
        final k = RegExp(r"= '([^']+)'").firstMatch(line)!.group(1)!;
        used++;
        if (!catalog.contains(k)) problems.add('${f.path}:${i + 1}: "$k" is not in the MF catalog');
      } else if (!isPerm) {
        for (final m in re.allMatches(line)) {
          final k = m.group(1)!;
          if (k.startsWith('mf.') && !k.startsWith('mf.module.') && !k.startsWith('mf.app.') && RegExp(r'^mf\.(user|rbac|branch|settings|flag|device|customer|loan|pin|collection|visit|note|samity|promise|attendance|leave|location|notice|inbox|report|audit|media|cash)\.').hasMatch(k)) {
            used++;
            if (!catalog.contains(k)) problems.add('${f.path}:${i + 1}: "$k" is not in the MF catalog');
          }
        }
      }
    }
  }
  if (problems.isNotEmpty) {
    stderr.writeln(problems.join('\n'));
    exit(1);
  }
  stdout.writeln('permissions OK: $used references, all in the MF catalog (${catalog.length} keys)');
}
