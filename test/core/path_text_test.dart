import 'package:ashar_alo/core/theme/alo_icons.dart';
import 'package:ashar_alo/core/ui/path_text.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// The app's fonts have no "→": settings paths draw it as the AloIcons arrow, and TalkBack reads the steps.
void main() {
  Widget host(Widget child) => MaterialApp(home: Scaffold(body: child));

  testWidgets('each "→" becomes one arrow icon; the words stay; TalkBack reads the steps', (t) async {
    final sem = t.ensureSemantics();
    await t.pumpWidget(host(const PathText('সেটিংস → অ্যাপস → আশার আলো')));
    expect(find.byIcon(AloIcons.arrow_forward_rounded), findsNWidgets(2));
    expect(find.textContaining('→', findRichText: true), findsNothing);
    expect(find.bySemanticsLabel('সেটিংস, অ্যাপস, আশার আলো'), findsOneWidget);
    sem.dispose();
  });

  testWidgets('text without an arrow is a plain Text', (t) async {
    await t.pumpWidget(host(const PathText('কোনো তীর নেই')));
    expect(find.text('কোনো তীর নেই'), findsOneWidget);
    expect(find.byIcon(AloIcons.arrow_forward_rounded), findsNothing);
  });
}
