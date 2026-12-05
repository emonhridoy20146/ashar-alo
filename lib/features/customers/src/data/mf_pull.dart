import 'dart:convert';

import 'package:drift/drift.dart';

import '../../../../core/api/api_models.dart';
import '../../../../core/db/app_database.dart';
import '../../../../core/sync/sync_handlers.dart';
import '../../../../core/text/search_text.dart';
import '../domain/phones.dart';

/// Pull handler for the MF `customer` entity (contract `MfCustomer`; the list item fields plus address, phones,
/// guarantor and the member's loans). Replaces the Howlader ERP-shaped handler (M3).
///
/// The server's figures are stored as sent (outstanding, arrears, pay state). Nothing here computes money.
class MfCustomerPullHandler implements PullHandler {
  /// [legacy] reads the Howlader-shaped payload the fake API still sends (removed with the ERP concepts in M3's
  /// last step, together with the tests that cover them).
  MfCustomerPullHandler(this.legacy);
  final PullHandler legacy;

  @override
  String get entity => 'customer';

  @override
  Future<void> upsert(AppDatabase db, String id, Json d) async {
    if (!d.containsKey('payState') && !d.containsKey('totals')) return legacy.upsert(db, id, d);
    final name = I18nText.fromJson(d['name']);
    final branch = (d['branch'] as Json?) ?? const {};
    final branchName = branch['name'] == null ? null : I18nText.fromJson(branch['name']);
    final loc = (d['location'] as Json?) ?? const {};
    final point = loc['point'] as Json?;
    final totals = (d['totals'] as Json?) ?? const {};
    final payState = (d['payState'] as String?) ?? 'none';
    final assignee = d['assignee'] as Json?;
    final assigneeName = assignee?['name'] == null ? null : I18nText.fromJson(assignee!['name']).bn;
    final addr = d['address'] as Json?;
    final address = addr == null
        ? null
        : [addr['line'], addr['village'], addr['union'], addr['upazila'], addr['district']].whereType<String>().where((s) => s.isNotEmpty).join(', ');
    final phoneList = _phones(d);
    final loans = [for (final l in ((d['loans'] as List?) ?? const [])) if (l is Json) l];
    final existing = await (db.select(db.customers)..where((t) => t.serverId.equals(id))).getSingleOrNull();
    final cycle = d['promiseCycle'] as Json?;
    // FR-MF-230 (contract 1.77.0): the member's samity, copied as sent. A payload without the key (an older server)
    // keeps what the phone has; `null` means no samity.
    final samity = d['samity'] as Json?;
    final hasSamity = d.containsKey('samityId') || d.containsKey('samity');
    final samityName = samity?['name'] == null ? null : I18nText.fromJson(samity!['name']);
    final samityId = hasSamity ? (d['samityId'] ?? samity?['id']) as String? : existing?.samityId;
    final samityCode = !hasSamity ? existing?.samityCode : (samityId == null ? null : samity?['code'] as String?);
    final samityBn = !hasSamity ? existing?.samityNameBn : (samityId == null ? null : samityName?.bn);
    final samityEn = !hasSamity ? existing?.samityNameEn : (samityId == null ? null : samityName?.en);
    final activity = d['activity'] as Json?;
    final instalment = loans
        .where((l) => l['status'] == 'active')
        .map((l) => ((l['plan'] as Json?)?['instalmentAmountPoisha'] as num?)?.toInt())
        .whereType<int>()
        .fold<int?>(null, (a, b) => (a ?? 0) + b);
    final search = customerSearchText(
      nameBn: name.bn,
      nameEn: name.en,
      code: d['code'] as String?,
      phones: [for (final p in phoneList) p.number],
      address: [address, d['fatherName'], d['memberNo'], d['nidLast4'], samityCode, samityBn, samityEn].whereType<String>().join(' '),
      invoiceNos: [for (final l in loans) ...[l['loanNo'], l['bookLoanNo']].whereType<String>()],
    );
    await db.into(db.customers).insertOnConflictUpdate(CustomersCompanion.insert(
          serverId: id,
          code: (d['code'] as String?) ?? id,
          nameBn: name.bn,
          nameEn: Value(name.en),
          phonesJson: Value(encodePhones(phoneList)),
          address: Value(address),
          lat: Value((point?['lat'] as num?)?.toDouble()),
          lng: Value((point?['lng'] as num?)?.toDouble()),
          locationStatus: Value((loc['status'] as String?) ?? (point == null ? 'missing' : 'ok')),
          totalOutstandingPoisha: Value((totals['outstandingPoisha'] as num?)?.toInt() ?? 0),
          installmentPoisha: Value(instalment ?? existing?.installmentPoisha),
          overduePoisha: Value((totals['arrearsPoisha'] as num?)?.toInt() ?? 0),
          nextDueDate: Value(totals['nextDueDate'] as String?),
          daysOverdue: Value((totals['daysOverdue'] as num?)?.toInt() ?? 0),
          dueToday: Value(payState == 'dueToday' || ((totals['dueTodayPoisha'] as num?)?.toInt() ?? 0) > 0),
          overdue: Value(payState == 'bad' || payState == 'missedMany' || payState == 'missedOne'),
          lastVisitAt: Value(activity?['lastVisitAt'] == null ? existing?.lastVisitAt : DateTime.parse(activity!['lastVisitAt'] as String).toUtc()),
          openPromiseId: Value(cycle?['promiseId'] as String?),
          openPromiseDate: Value(cycle?['promisedDate'] as String?),
          openPromisePoisha: Value((cycle?['promisedAmountPoisha'] as num?)?.toInt()),
          assigneeId: Value(assignee?['id'] as String?),
          assigneeName: Value(assigneeName),
          branchId: Value((branch['id'] ?? d['branchId']) as String?),
          branchCode: Value(branch['code'] as String?),
          branchNameBn: Value(branchName?.bn),
          branchNameEn: Value(branchName?.en),
          guarantorJson: Value(d['guarantor'] == null ? existing?.guarantorJson : jsonEncode(d['guarantor'])),
          activityJson: Value(activity == null ? existing?.activityJson : jsonEncode(activity)),
          promiseState: Value((cycle?['state'] as String?) ?? 'none'),
          promiseCycleJson: Value(cycle == null ? null : jsonEncode(cycle)),
          payState: Value(payState),
          memberNo: Value(d['memberNo'] as String?),
          fatherName: Value(d['fatherName'] as String?),
          nidLast4: Value(d['nidLast4'] as String?),
          samityId: Value(samityId),
          samityCode: Value(samityCode),
          samityNameBn: Value(samityBn),
          samityNameEn: Value(samityEn),
          searchText: Value(search),
          version: Value((d['version'] as num?)?.toInt() ?? 0),
        ));
    if (d['loans'] is List) {
      await (db.delete(db.mfLoans)..where((t) => t.customerId.equals(id))).go();
      final keep = {for (final l in loans) l['id'] as String};
      for (final p in await (db.select(db.plans)..where((t) => t.customerId.equals(id))).get()) {
        if (!keep.contains(p.erpPlanId)) {
          await (db.delete(db.scheduleLines)..where((t) => t.erpPlanId.equals(p.erpPlanId))).go();
          await (db.delete(db.plans)..where((t) => t.erpPlanId.equals(p.erpPlanId))).go();
        }
      }
      for (final l in loans) {
        await MfLoanPullHandler.write(db, l);
      }
    }
  }

  /// A deleted customer (closed out of scope or tombstoned) goes with its loans; unsynced collections, visits and
  /// the outbox stay (CLAUDE.md §2.4) and the server answers them.
  @override
  Future<void> delete(AppDatabase db, String id, {String? reason}) async {
    await legacy.delete(db, id, reason: reason);
    for (final p in await (db.select(db.plans)..where((t) => t.customerId.equals(id))).get()) {
      await (db.delete(db.scheduleLines)..where((t) => t.erpPlanId.equals(p.erpPlanId))).go();
    }
    await (db.delete(db.plans)..where((t) => t.customerId.equals(id))).go();
    await (db.delete(db.mfLoans)..where((t) => t.customerId.equals(id))).go();
    await (db.delete(db.customers)..where((t) => t.serverId.equals(id))).go();
  }

  static List<CustomerPhone> _phones(Json d) {
    final out = <CustomerPhone>[];
    void add(Object? n, {bool primary = false}) {
      if (n is String && n.isNotEmpty && !out.any((p) => p.number == n)) out.add(CustomerPhone(number: n, primary: primary && out.isEmpty));
    }

    add(d['phone'], primary: true);
    for (final p in ((d['phones'] as List?) ?? const [])) {
      if (p is Json && p['of'] != 'guarantor') add(p['number']);
    }
    return out;
  }
}

/// Pull handler for the MF `loan` entity (contract `MfLoan`).
class MfLoanPullHandler implements PullHandler {
  @override
  String get entity => 'loan';

  @override
  Future<void> upsert(AppDatabase db, String id, Json d) => write(db, {...d, 'id': id});

  @override
  Future<void> delete(AppDatabase db, String id, {String? reason}) async {
    await (db.delete(db.scheduleLines)..where((t) => t.erpPlanId.equals(id))).go();
    await (db.delete(db.plans)..where((t) => t.erpPlanId.equals(id))).go();
    await (db.delete(db.mfLoans)..where((t) => t.id.equals(id))).go();
  }

  /// Stores the loan and bridges it onto the plan tables the collect flow, the schedule and the Home row already
  /// read (`plans.erp_plan_id` = loan id, `invoice_no` = loan number), until M3's last step replaces them.
  static Future<void> write(AppDatabase db, Json l) async {
    await _writeLoan(db, l);
    final id = l['id'] as String;
    final lines = [for (final x in ((l['lines'] as List?) ?? const [])) if (x is Json) x];
    final status = l['status'] as String? ?? 'active';
    await (db.delete(db.scheduleLines)..where((t) => t.erpPlanId.equals(id))).go();
    await db.into(db.plans).insertOnConflictUpdate(PlansCompanion.insert(
          erpPlanId: id,
          customerId: l['customerId'] as String,
          product: 'ঋণ',
          startDate: (l['takenOn'] as String?) ?? '',
          finalDueDate: (l['maturityDate'] as String?) ?? '',
          installmentCount: lines.length,
          totalPayablePoisha: ((l['openingReceivablePoisha'] as num?)?.toInt() ?? 0) + ((l['adjustmentsPoisha'] as num?)?.toInt() ?? 0),
          paidPoisha: (l['paidPoisha'] as num?)?.toInt() ?? 0,
          outstandingPoisha: (l['outstandingPoisha'] as num?)?.toInt() ?? 0,
          status: status == 'active' ? 'active' : (status == 'paid_off' ? 'closed' : 'cancelled'),
          kind: const Value('installment'),
          invoiceNo: Value(l['loanNo'] as String?),
          saleDate: Value(l['takenOn'] as String?),
          frequency: Value((l['plan'] as Json?)?['frequency'] as String?),
          writtenOffPoisha: Value((l['writtenOffPoisha'] as num?)?.toInt() ?? 0),
        ));
    for (final x in lines) {
      await db.into(db.scheduleLines).insertOnConflictUpdate(ScheduleLinesCompanion.insert(
            erpPlanId: id,
            seq: (x['seq'] as num).toInt(),
            dueDate: x['dueDate'] as String,
            amountPoisha: (x['amountPoisha'] as num).toInt(),
            paidPoisha: (x['paidPoisha'] as num?)?.toInt() ?? 0,
            status: (x['status'] as String?) ?? 'upcoming',
          ));
    }
  }

  static Future<void> _writeLoan(AppDatabase db, Json l) => db.into(db.mfLoans).insertOnConflictUpdate(MfLoansCompanion.insert(
        id: l['id'] as String,
        customerId: l['customerId'] as String,
        branchId: (l['branchId'] as String?) ?? '',
        loanNo: (l['loanNo'] as String?) ?? (l['id'] as String),
        bookLoanNo: Value(l['bookLoanNo'] as String?),
        status: (l['status'] as String?) ?? 'active',
        outstandingPoisha: Value((l['outstandingPoisha'] as num?)?.toInt() ?? 0),
        arrearsPoisha: Value((l['arrearsPoisha'] as num?)?.toInt() ?? 0),
        instalmentPoisha: Value(((l['plan'] as Json?)?['instalmentAmountPoisha'] as num?)?.toInt()),
        maturityDate: Value(l['maturityDate'] as String?),
        version: Value((l['version'] as num?)?.toInt() ?? 0),
        dataJson: jsonEncode(l),
      ));
}
