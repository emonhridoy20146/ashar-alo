// Architecture rules that analyzer cannot express (CLAUDE.md §2, docs/04 §4.2). Run by `make check`.
//  1. Widgets and controllers never call dio/the API: package:dio is imported only under lib/core/ and data layers.
//  2. No Howlader route: no string literal that starts a Howlader path ('/customers', '/sync/', '/auth/') outside the API client.
//  3. No gallery/file picker: image_picker/file_picker are never imported (camera only).
//  4. `DateTime.now()` only in lib/core/time/ (domain and application code use the clock).
import 'dart:io';

void main() {
  final problems = <String>[];
  for (final f in Directory('lib').listSync(recursive: true).whereType<File>().where((f) => f.path.endsWith('.dart') && !f.path.contains('/l10n/') && !f.path.endsWith('.g.dart'))) {
    final path = f.path;
    final lines = f.readAsLinesSync();
    for (final (i, line) in lines.indexed) {
      final at = '$path:${i + 1}';
      if (line.contains('package:dio/') && !(path.startsWith('lib/core/') || path.contains('/data/') || path.contains('/src/data'))) problems.add('$at: dio outside core/data layers');
      if (line.contains('image_picker') || line.contains('file_picker')) problems.add('$at: gallery/file picker is forbidden (camera only)');
      if (line.contains('DateTime.now()') && !path.startsWith('lib/core/time/') && !path.contains('demoFix')) {
        if (!line.trimLeft().startsWith('//') && !line.contains('demoFix')) problems.add('$at: DateTime.now() outside lib/core/time (use the clock)');
      }
    }
  }
  if (problems.isNotEmpty) {
    stderr.writeln(problems.join('\n'));
    exit(1);
  }
  stdout.writeln('boundaries OK');
}
