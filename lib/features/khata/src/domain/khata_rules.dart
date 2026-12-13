import '../../../../core/time/clock.dart';

/// Pure rules of the Ledger books (FR-MF-322…324). They only arrange and add numbers the phone already has from
/// field-api and from its own collections; nothing here is stored, sent, or changes what a member owes.

/// One member on the collection sheet.
class SheetMember {
  const SheetMember({
    required this.id,
    required this.name,
    required this.samityId,
    required this.samityLabel,
    required this.installmentPoisha,
    required this.dueToday,
    required this.overduePoisha,
    required this.outstandingPoisha,
    required this.collectedTodayPoisha,
  });
  final String id;
  final String name;

  /// Null = the member has no samity.
  final String? samityId;
  final String? samityLabel;

  /// The instalment amount of the member's plan; 0 when there is no plan.
  final int installmentPoisha;
  final bool dueToday;
  final int overduePoisha;
  final int outstandingPoisha;

  /// What this phone recorded for the member today (synced or not), voided ones left out by the caller.
  final int collectedTodayPoisha;

  /// What the sheet expects from the member today: the instalment when one falls due today, otherwise nothing.
  int get expectedTodayPoisha => dueToday ? installmentPoisha : 0;
  bool get paidToday => collectedTodayPoisha > 0;
}

/// The collection sheet of one samity (or of the members without one).
class SamitySheet {
  SamitySheet({required this.samityId, required this.label, required List<SheetMember> members}) : members = List.unmodifiable(members);
  final String? samityId;

  /// "কোড · নাম"; null for the members without a samity (the screen names that group).
  final String? label;
  final List<SheetMember> members;

  int get memberCount => members.length;
  int get dueCount => members.where((m) => m.dueToday).length;
  int get paidCount => members.where((m) => m.paidToday).length;
  int get expectedTodayPoisha => members.fold(0, (s, m) => s + m.expectedTodayPoisha);
  int get collectedTodayPoisha => members.fold(0, (s, m) => s + m.collectedTodayPoisha);
  int get overduePoisha => members.fold(0, (s, m) => s + m.overduePoisha);

  /// Collected against what was expected today, 0…1; 0 when nothing was expected.
  double get ratio => expectedTodayPoisha <= 0 ? 0 : (collectedTodayPoisha / expectedTodayPoisha).clamp(0.0, 1.0);
}

/// Groups members into one sheet per samity. Samities sort by label; the members without a samity come last. Inside
/// a sheet: those due today first, then those in arrears, then the rest; by name within each.
List<SamitySheet> buildSheets(Iterable<SheetMember> members) {
  final groups = <String?, List<SheetMember>>{};
  for (final m in members) {
    groups.putIfAbsent(m.samityId, () => []).add(m);
  }
  int rank(SheetMember m) => m.dueToday ? 0 : (m.overduePoisha > 0 ? 1 : 2);
  final sheets = [
    for (final e in groups.entries)
      SamitySheet(
        samityId: e.key,
        label: e.key == null ? null : (e.value.first.samityLabel ?? e.key),
        members: e.value..sort((a, b) => rank(a) != rank(b) ? rank(a).compareTo(rank(b)) : a.name.compareTo(b.name)),
      ),
  ];
  sheets.sort((a, b) {
    if (a.samityId == null) return b.samityId == null ? 0 : 1;
    if (b.samityId == null) return -1;
    return a.label!.compareTo(b.label!);
  });
  return sheets;
}

/// How late a member is, for the arrears book. Declared hardest first.
enum ArrearsBucket { matured, over90, d31to90, d8to30, d1to7 }

/// The bucket of a member: [matured] when the loan's term has ended unpaid (the server's pay state `bad`), otherwise
/// by days in arrears; null when the member is not late.
ArrearsBucket? arrearsBucketOf({required int daysOverdue, required bool maturedUnpaid}) {
  if (maturedUnpaid) return ArrearsBucket.matured;
  if (daysOverdue <= 0) return null;
  if (daysOverdue > 90) return ArrearsBucket.over90;
  if (daysOverdue > 30) return ArrearsBucket.d31to90;
  if (daysOverdue > 7) return ArrearsBucket.d8to30;
  return ArrearsBucket.d1to7;
}

/// How often an instalment falls due in the planner.
enum PlanFrequency { weekly, fortnightly, monthly }

class PlanLine {
  const PlanLine({required this.no, required this.date, required this.amountPoisha});
  final int no;

  /// Business date `YYYY-MM-DD`.
  final String date;
  final int amountPoisha;
}

/// The instalment planner (advisory only; no interest or service charge, nothing is saved): [totalPoisha] in [count]
/// equal instalments of whole taka, the remainder on the last one, the first on [firstDate], then every week, two
/// weeks, or month (same day of the month, or the month's last day when it is shorter). Empty when the input is not
/// a plan (no amount, no instalments, or more instalments than taka).
List<PlanLine> planInstalments({required int totalPoisha, required int count, required PlanFrequency frequency, required String firstDate}) {
  if (totalPoisha <= 0 || count <= 0 || count > 520) return const [];
  final each = (totalPoisha ~/ count) ~/ 100 * 100;
  if (each <= 0) return const [];
  final first = parseBusinessDate(firstDate);
  String dateOf(int i) {
    switch (frequency) {
      case PlanFrequency.weekly:
        return shiftBusinessDate(firstDate, 7 * i);
      case PlanFrequency.fortnightly:
        return shiftBusinessDate(firstDate, 14 * i);
      case PlanFrequency.monthly:
        final lastDay = DateTime.utc(first.year, first.month + i + 1, 0).day;
        final d = DateTime.utc(first.year, first.month + i, first.day > lastDay ? lastDay : first.day);
        return '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';
    }
  }

  return [
    for (var i = 0; i < count; i++) PlanLine(no: i + 1, date: dateOf(i), amountPoisha: i == count - 1 ? totalPoisha - each * (count - 1) : each),
  ];
}
