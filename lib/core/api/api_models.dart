// Typed models for the field-api v1 contract (`field-api/docs/openapi.yaml`,
// version pinned in `contract.lock`). Hand-written per ADR-M04's alternative
// (generator output for oneOf / nullable unions was not reliable); every
// model is covered by fixture tests in test/core/api/. Field names mirror
// the contract exactly — do not rename.
//
// JSON shape helpers only; no business logic here.

typedef Json = Map<String, dynamic>;

T? _opt<T>(Json j, String k) => j[k] as T?;

DateTime? _date(Object? v) => v == null ? null : DateTime.parse(v as String).toUtc();

class I18nText {
  const I18nText({required this.bn, this.en});
  factory I18nText.fromJson(Object? j) {
    if (j is String) return I18nText(bn: j, en: j);
    final m = (j as Json?) ?? const {};
    return I18nText(bn: (m['bn'] ?? m['en'] ?? '') as String, en: m['en'] as String?);
  }
  final String bn;
  final String? en;

  String of(String lang) => lang == 'en' ? (en ?? bn) : bn;
  Json toJson() => {'bn': bn, if (en != null) 'en': en};
}

/// RFC 9457 problem (+ `code`).
class Problem {
  const Problem({required this.status, required this.code, required this.title, this.detail, this.details});
  factory Problem.fromJson(Json j) => Problem(
        status: (j['status'] as num?)?.toInt() ?? 0,
        code: (j['code'] as String?) ?? 'UNKNOWN',
        title: (j['title'] as String?) ?? '',
        detail: j['detail'] as String?,
        details: j['details'] as Json?,
      );
  final int status;
  final String code;
  final String title;
  final String? detail;
  final Json? details;
}

class ApiUser {
  const ApiUser({
    required this.id,
    required this.name,
    required this.role,
    required this.branchIds,
    required this.employeeCode,
    this.samityIds = const [],
    this.phone,
    this.mustChangePassword = false,
    this.cashLimitPoisha,
    this.locale = 'bn',
    this.shiftId,
  });
  factory ApiUser.fromJson(Json j) => ApiUser(
        id: j['id'] as String,
        name: I18nText.fromJson(j['name']),
        role: (j['role'] as String?) ?? 'field_staff',
        branchIds: j['branches'] is List
            ? [for (final b in j['branches'] as List) (b as Json)['id'] as String]
            : ((j['branchIds'] as List?) ?? const []).cast<String>(),
        employeeCode: (j['employeeCode'] as String?) ?? '',
        samityIds: ((j['samityIds'] as List?) ?? const []).whereType<String>().toList(),
        phone: j['phone'] as String?,
        mustChangePassword: (j['mustChangePassword'] as bool?) ?? false,
        cashLimitPoisha: (j['cashLimitPoisha'] as num?)?.toInt(),
        locale: (j['locale'] as String?) ?? 'bn',
        shiftId: j['shiftId'] as String?,
      );
  final String id;
  final I18nText name;
  final String role;
  final List<String> branchIds;

  /// The samities the user works with (contract 1.77.0, FR-MF-230); empty = no limit by samity. Informational: the
  /// server already sends only these samities and their members.
  final List<String> samityIds;
  final String employeeCode;
  final String? phone;
  final bool mustChangePassword;
  final int? cashLimitPoisha;
  final String locale;
  final String? shiftId;

  Json toJson() => {
        'id': id,
        'name': name.toJson(),
        'role': role,
        'branchIds': branchIds,
        'samityIds': samityIds,
        'employeeCode': employeeCode,
        'phone': phone,
        'mustChangePassword': mustChangePassword,
        'cashLimitPoisha': cashLimitPoisha,
        'locale': locale,
        'shiftId': shiftId,
      };

  ApiUser copyWith({bool? mustChangePassword}) => ApiUser(
        id: id,
        name: name,
        role: role,
        branchIds: branchIds,
        samityIds: samityIds,
        employeeCode: employeeCode,
        phone: phone,
        mustChangePassword: mustChangePassword ?? this.mustChangePassword,
        cashLimitPoisha: cashLimitPoisha,
        locale: locale,
        shiftId: shiftId,
      );
}

/// The server names its switches `mf.module.collections`; the app's features ask for `module.collections`
/// (`FeatureManifest.flag`). Both spellings come in as the second one, so a feature is on exactly when the
/// server says so. Without this every feature would read as off against the real server.
Map<String, bool>? normalizeFlags(Json? raw) =>
    raw?.map((k, v) => MapEntry(k.startsWith('mf.') ? k.substring(3) : k, v as bool));

/// Same for the settings the server hands to the app: `mf.location.sampling` is read as `location.sampling`.
/// `org.hotline` is also kept as the short `hotline` the help screen asks for.
Json? normalizeSettings(Json? raw) {
  if (raw == null) return null;
  final out = <String, dynamic>{for (final e in raw.entries) (e.key.startsWith('mf.') ? e.key.substring(3) : e.key): e.value};
  if (out.containsKey('org.hotline')) out['hotline'] = out['org.hotline'];
  return out;
}

class LoginResponse {
  const LoginResponse({
    required this.accessToken,
    required this.refreshToken,
    required this.user,
    required this.permissions,
    required this.flags,
    this.accessTokenExpiresAt,
    this.serverTime,
    this.attendanceRequired,
  });
  /// Accepts the MF contract (`MfAuthResponse`: `expiresIn` seconds, permissions/flags inside `user`) and the
  /// older flat shape the fake API still uses.
  factory LoginResponse.fromJson(Json j) {
    final u = j['user'] as Json;
    return LoginResponse(
      accessToken: j['accessToken'] as String,
      refreshToken: (j['refreshToken'] as String?) ?? '',
      accessTokenExpiresAt: _date(j['accessTokenExpiresAt']),
      user: ApiUser.fromJson(u),
      permissions: ((j['permissions'] ?? u['permissions']) as List? ?? const []).cast<String>(),
      flags: normalizeFlags((j['flags'] ?? u['flags']) as Json?) ?? const {},
      serverTime: _date(j['serverTime']),
      attendanceRequired: attendanceRequiredIn(j) ?? (u['attendanceRequired'] as bool?),
    );
  }
  final String accessToken;
  final String refreshToken;
  final DateTime? accessTokenExpiresAt;

  /// Contract 1.45.0: false when this user never gives attendance (super admin); null from an older server.
  final bool? attendanceRequired;
  final ApiUser user;
  final List<String> permissions;
  final Map<String, bool> flags;
  final DateTime? serverTime;
}

class TileProviderConfig {
  const TileProviderConfig({required this.urlTemplate, required this.attribution, this.maxZoom = 19, this.subdomains = const []});
  factory TileProviderConfig.fromJson(Json j) => TileProviderConfig(
        urlTemplate: j['urlTemplate'] as String,
        attribution: (j['attribution'] as String?) ?? '',
        maxZoom: (j['maxZoom'] as num?)?.toInt() ?? 19,
        subdomains: ((j['subdomains'] as List?) ?? const []).cast<String>(),
      );
  final String urlTemplate;
  final String attribution;
  final int maxZoom;
  final List<String> subdomains;

  /// Development default (OSM standard tiles; NOT for production volume —
  /// ADR-014: production provider comes from /meta/app-config).
  static const osmDev = TileProviderConfig(
    urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
    attribution: '© OpenStreetMap contributors',
  );
}

class AppConfig {
  const AppConfig({
    required this.minAppVersion,
    this.latestAppVersion,
    this.storeUrl,
    this.killSwitch = false,
    this.tileProvider,
    this.mapProvider,
    this.privacyNoticeVersion,
    this.serverTime,
  });
  factory AppConfig.fromJson(Json j) => AppConfig(
        minAppVersion: (j['minVersion'] ?? j['minAppVersion'] ?? '0.0.0') as String,
        latestAppVersion: (j['latestVersion'] ?? j['latestAppVersion']) as String?,
        storeUrl: (j['downloadUrl'] ?? j['storeUrl']) as String?,
        killSwitch: j['enabled'] == false || ((j['killSwitch'] as bool?) ?? false),
        tileProvider: j['tileProvider'] is Json ? TileProviderConfig.fromJson(j['tileProvider'] as Json) : null,
        mapProvider: j['mapProvider'] is Json ? j['mapProvider'] as Json : null,
        privacyNoticeVersion: j['privacyNoticeVersion'] as String?,
        serverTime: _date(j['serverTime']),
      );
  final String minAppVersion;
  final String? latestAppVersion;
  final String? storeUrl;
  final bool killSwitch;
  final TileProviderConfig? tileProvider;

  /// The office's map provider (FR-MF-325): `kind` (osm | barikoi | google | custom), `urlTemplate`, `subdomains`,
  /// `attribution`, `maxZoom`, `fallbackUrlTemplate`. Read by `MapProviderConfig.fromAppConfig`; null from an older
  /// server.
  final Json? mapProvider;
  final String? privacyNoticeVersion;
  final DateTime? serverTime;
}

/// `SyncMutation` (push item).
class SyncMutation {
  const SyncMutation({required this.mutationId, required this.entity, required this.op, required this.payload, this.createdAt});
  final String mutationId;
  final String entity;
  final String op;
  final Json payload;
  final DateTime? createdAt;

  Json toJson() => {
        'mutationId': mutationId,
        'entity': entity,
        'op': op,
        'payload': payload,
        if (createdAt != null) 'clientTime': createdAt!.toUtc().toIso8601String(),
      };

  /// Contract enum `SyncMutation.entity`. Pushing anything else is a bug.
  static const entities = {
    'visit', 'collection', 'note', 'promise', 'promise_cancel', 'deposit', //
    'attendance_event', 'tag', 'location_proposal', 'pin_proposal', 'visit_checkout', 'handover_decision', 'cash_closing', 'contact_attempt',
    'notice_ack', // MF contract
    'task_resolve_request', // 1.20.0
    'attendance_selfie', // 1.21.0
    'customer_phone', // 1.23.0
    'place', 'place_edit', 'place_move_request', // 1.38.0
    'prospect', // 1.45.0 (FR-M-073; create and update ops)
    'request', 'request_comment', // 1.48.0 (FR-M-075, staff requests)
    'customer_secondary_address', // 1.65.0 (FR-CUS-025, FR-M-101)
  };
}

class SyncPushResult {
  const SyncPushResult({
    required this.mutationId,
    required this.result,
    this.entityId,
    this.status,
    this.conflictCode,
    this.conflictMessage,
    this.error,
    this.retryable = false,
    this.outcome,
    this.requestId,
  });
  factory SyncPushResult.fromJson(Json j) {
    final c = j['conflict'] as Json?;
    return SyncPushResult(
      mutationId: j['mutationId'] as String,
      // MF contract: `status` is applied | replayed | conflict | rejected with flat `code`/`message`.
      result: (j['result'] ?? j['status']) as String,
      entityId: j['entityId'] as String?,
      status: j['status'] as String?,
      conflictCode: c?['code'] as String? ?? (j['result'] == null ? j['code'] as String? : null),
      conflictMessage: c != null
          ? I18nText.fromJson(c['message'])
          : (j['result'] == null && j['message'] is String ? I18nText.fromJson(j['message']) : null),
      error: j['error'] == null ? null : Problem.fromJson(j['error'] as Json),
      retryable: j['retryable'] == true,
      outcome: j['outcome'] as String?,
      requestId: j['requestId'] as String?,
    );
  }
  final String mutationId;

  /// customer_secondary_address only (1.65.0): added | requested | applied | unchanged.
  final String? outcome;

  /// customer_secondary_address only (1.65.0): the pending request it created.
  final String? requestId;

  /// applied | replayed | conflict | rejected
  final String result;
  final String? entityId;
  final String? status;
  final String? conflictCode;
  final I18nText? conflictMessage;
  final Problem? error;

  /// Only on `rejected`: a transient server failure; keep it queued (1.5.0).
  final bool retryable;
}

class SyncPushResponse {
  const SyncPushResponse({required this.results, this.serverTime});
  factory SyncPushResponse.fromJson(Json j) => SyncPushResponse(
        results: ((j['results'] as List?) ?? const []).map((e) => SyncPushResult.fromJson(e as Json)).toList(),
        serverTime: _date(j['serverTime']),
      );
  final List<SyncPushResult> results;
  final DateTime? serverTime;
}

class SyncChange {
  const SyncChange({required this.seq, required this.entity, required this.op, required this.id, this.data, this.reason});
  factory SyncChange.fromJson(Json j) => SyncChange(
        seq: (j['seq'] as num?)?.toInt() ?? 0,
        entity: j['entity'] as String,
        // A snapshot row (GET /mf/sync/bootstrap) carries no `op`: it is always an upsert.
        op: (j['op'] as String?) ?? 'upsert',
        id: j['id'] as String,
        data: j['data'] as Json?,
        reason: j['reason'] as String?,
      );
  final int seq;
  final String entity;

  /// upsert | delete
  final String op;
  final String id;
  final Json? data;
  final String? reason;
}

class CashPositionDto {
  const CashPositionDto({required this.onHandPoisha, required this.limitPoisha, this.pendingDepositsPoisha = 0, this.state = 'ok'});
  factory CashPositionDto.fromJson(Json j) => CashPositionDto(
        onHandPoisha: (j['onHandPoisha'] as num?)?.toInt() ?? 0,
        limitPoisha: (j['limitPoisha'] as num?)?.toInt() ?? 0,
        pendingDepositsPoisha: (j['pendingDepositsPoisha'] as num?)?.toInt() ?? 0,
        state: (j['state'] as String?) ?? 'ok',
      );
  final int onHandPoisha;
  final int limitPoisha;
  final int pendingDepositsPoisha;
  final String state;
}

class SyncPullResponse {
  const SyncPullResponse({
    required this.changes,
    required this.nextCursor,
    required this.hasMore,
    this.bootstrapCursor,
    this.permissions,
    this.flags,
    this.settings,
    this.cash,
    this.target,
    this.serverTime,
    this.attendanceRequired,
    this.erpSync,
  });
  factory SyncPullResponse.fromJson(Json j) => SyncPullResponse._from(
        j,
        changes: (j['changes'] as List?) ?? const [],
        nextCursor: (j['nextCursor'] ?? j['pullCursor'] ?? '') as String,
        hasMore: (j['hasMore'] as bool?) ?? false,
      );

  /// GET /sync/bootstrap (contract SyncBootstrapResponse): the snapshot is in `items`, `nextCursor` pages the
  /// snapshot itself (null on the last page) and `pullCursor`, on the last page only, is where /sync/pull starts.
  /// Until 0.12.4 the app read it like a pull page and stored nothing of the snapshot (FR-M-032).
  factory SyncPullResponse.fromBootstrapJson(Json j) {
    final page = j['nextCursor'] as String?;
    // MF contract: `done` + `feedSeq` (where the first pull starts); the older shape used `pullCursor`.
    final done = j['done'] as bool?;
    return SyncPullResponse._from(
      j,
      changes: (j['items'] as List?) ?? (j['changes'] as List?) ?? const [],
      nextCursor: (j['pullCursor'] as String?) ?? (j['feedSeq'] == null ? '' : '${j['feedSeq']}'),
      hasMore: done != null ? !done : (page != null && page.isNotEmpty),
      bootstrapCursor: page,
    );
  }

  factory SyncPullResponse._from(Json j, {required List<dynamic> changes, required String nextCursor, required bool hasMore, String? bootstrapCursor}) {
    final perms = j['permissions'];
    final me = j['me'] as Json?;
    return SyncPullResponse(
      changes: changes.map((e) => SyncChange.fromJson(e as Json)).toList(),
      nextCursor: nextCursor,
      hasMore: hasMore,
      bootstrapCursor: bootstrapCursor,
      permissions: perms is Json
          ? ((perms['keys'] as List?) ?? const []).cast<String>()
          : perms is List
              ? perms.cast<String>()
              : me == null
                  ? null
                  : ((me['permissions'] as List?) ?? const []).cast<String>(),
      attendanceRequired: attendanceRequiredIn(j) ?? (me?['attendanceRequired'] as bool?),
      flags: normalizeFlags((j['flags'] ?? me?['flags']) as Json?),
      settings: normalizeSettings(_opt<Json>(j, 'settings')),
      cash: j['cash'] == null ? null : CashPositionDto.fromJson(j['cash'] as Json),
      target: j['target'] == null ? null : MyTarget.fromJson(j['target'] as Json),
      serverTime: _date(j['serverTime']),
      erpSync: j['erpSync'] is Json ? ErpSyncOutcome.fromJson(j['erpSync'] as Json) : null,
    );
  }
  final List<SyncChange> changes;
  final String nextCursor;
  final bool hasMore;

  /// Bootstrap only: the cursor of the next snapshot page (not a pull cursor).
  final String? bootstrapCursor;
  final List<String>? permissions;

  /// Contract 1.45.0 session snapshot: does this user give attendance? null when the server does not say.
  final bool? attendanceRequired;
  final Map<String, bool>? flags;
  final Json? settings;
  final CashPositionDto? cash;

  /// My daily target (1.10.0; only while flag module.targets is on).
  final MyTarget? target;
  final DateTime? serverTime;

  /// 1.56.0 (FR-ERP-012): only on `GET /sync/pull?fresh=true`, what the server's short ERP sync did.
  final ErpSyncOutcome? erpSync;
}

/// Contract 1.56.0 `FreshSyncOutcome`: the ERP sync a pull-to-refresh asked for (`GET /sync/pull?fresh=true`).
class ErpSyncOutcome {
  const ErpSyncOutcome({required this.ran, this.coalesced = false, this.skipped, this.partial = false, this.lastSyncAt});
  factory ErpSyncOutcome.fromJson(Json j) => ErpSyncOutcome(
        ran: (j['ran'] as bool?) ?? false,
        coalesced: (j['coalesced'] as bool?) ?? false,
        skipped: j['skipped'] as String?,
        partial: (j['partial'] as bool?) ?? false,
        lastSyncAt: _date(j['lastSyncAt']),
      );

  /// This request ran (or joined) an ERP sync before pulling.
  final bool ran;
  final bool coalesced;

  /// Why no run happened: `recent`, `busy` or `erp_unavailable`.
  final String? skipped;

  /// The run stopped for time; the rest comes with the next sync.
  final bool partial;

  /// When an ERP sync last ended on the server.
  final DateTime? lastSyncAt;
}

/// Contract 1.56.0 `CustomerFreshness`: only on `GET /customers/{id}?fresh=true`.
class CustomerFreshness {
  const CustomerFreshness({required this.source, this.reason, this.erpFetchedAt});
  factory CustomerFreshness.fromJson(Json j) => CustomerFreshness(
        source: (j['source'] as String?) ?? 'cache',
        reason: j['reason'] as String?,
        erpFetchedAt: _date(j['erpFetchedAt']),
      );

  /// `erp` = fetched from the ERP in this call; `cache` = the server's cached copy ([reason] says why).
  final String source;

  /// `timeout`, `erp_unavailable` or `not_in_erp`.
  final String? reason;
  final DateTime? erpFetchedAt;

  bool get fromErp => source == 'erp';
}

/// The caller's effective target for one business day (contract 1.10.0).
/// Visits are compared with visit credit (solo + joint × cowork.visitCredit).
class MyTarget {
  const MyTarget({required this.businessDate, required this.amountPoisha, required this.visits, this.source = 'branch', this.workingDay = true});
  factory MyTarget.fromJson(Json j) => MyTarget(
        businessDate: j['businessDate'] as String,
        amountPoisha: ((j['amountPoisha'] as num?) ?? 0).toInt(),
        visits: ((j['visits'] as num?) ?? 0).toDouble(),
        source: (j['source'] as String?) ?? 'branch',
        workingDay: (j['workingDay'] as bool?) ?? true,
      );
  final String businessDate;
  final int amountPoisha;

  /// A number, not a count: compared with visit credit, so it can be 12.5.
  final double visits;

  /// personal | branch
  final String source;

  /// false on weekly off, holiday or approved leave (targets are 0).
  final bool workingDay;

  Json toJson() => {'businessDate': businessDate, 'amountPoisha': amountPoisha, 'visits': visits, 'source': source, 'workingDay': workingDay};
}

class ReceiptBlockDto {
  const ReceiptBlockDto({required this.prefix, required this.businessDate, required this.from, required this.to});
  /// MF contract `MfReceiptBlock` (`prefix`, `fromSeq`, `toSeq`): the server's prefix already ends with the day
  /// (`AA-GLC-FSA-261115`) and the phone appends it when it formats a number, so the day is cut off here.
  factory ReceiptBlockDto.fromJson(Json j, {String? businessDate}) => ReceiptBlockDto(
        prefix: (j['prefix'] as String).replaceFirst(RegExp(r'-\d{6}$'), ''),
        businessDate: (j['businessDate'] as String?) ?? businessDate!,
        from: ((j['fromSeq'] ?? j['from']) as num).toInt(),
        to: ((j['toSeq'] ?? j['to']) as num).toInt(),
      );
  final String prefix;
  final String businessDate;
  final int from;
  final int to;
}

/// `attendanceRequired` (contract 1.45.0) wherever the server puts it in a login, `/auth/me` or sync answer:
/// top level, in `user`, in `me` or in the `permissions` block. null when absent (older server = required).
bool? attendanceRequiredIn(Json j) {
  for (final o in [j, j['user'], j['me'], j['permissions']]) {
    if (o is Map && o['attendanceRequired'] is bool) return o['attendanceRequired'] as bool;
  }
  return null;
}
