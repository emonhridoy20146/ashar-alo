import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_models.dart';
import '../../../core/api/field_api.dart';
import '../../../core/providers.dart';

/// One notification of the centre (field-api `GET /notifications`).
class AppNotification {
  const AppNotification({required this.id, required this.type, required this.title, required this.createdAt, this.body, this.link, this.read = false});

  factory AppNotification.fromJson(Json j) => AppNotification(
        id: j['id'] as String,
        type: (j['type'] as String?) ?? '',
        title: (j['title'] as String?) ?? '',
        body: j['body'] as String?,
        link: j['link'] as String?,
        read: (j['read'] as bool?) ?? false,
        createdAt: DateTime.parse(j['createdAt'] as String).toUtc(),
      );

  final String id;
  final String type;
  final String title;
  final String? body;
  final String? link;
  final bool read;
  final DateTime createdAt;
}

enum NotificationsError { offline, failed }

class NotificationsPage {
  const NotificationsPage({this.items = const [], this.unread = 0, this.error});
  final List<AppNotification> items;
  final int unread;
  final NotificationsError? error;
}

class NotificationsService {
  NotificationsService(this._ref);
  final Ref _ref;

  Future<NotificationsPage> load() async {
    try {
      final j = await _ref.read(fieldApiProvider).notifications();
      return NotificationsPage(
        items: [for (final x in (j['items'] as List).cast<Json>()) AppNotification.fromJson(x)],
        unread: (j['unread'] as num?)?.toInt() ?? 0,
      );
    } on ApiException catch (e) {
      return NotificationsPage(error: e.isNetwork ? NotificationsError.offline : NotificationsError.failed);
    }
  }

  /// Marks [ids] (or everything) read. Returns false when the network or server refused it.
  Future<bool> markRead({List<String>? ids, bool all = false}) async {
    try {
      await _ref.read(fieldApiProvider).markNotificationsRead(ids: ids, all: all);
      return true;
    } on ApiException {
      return false;
    }
  }
}

final notificationsServiceProvider = Provider<NotificationsService>(NotificationsService.new);
