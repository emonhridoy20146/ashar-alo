import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ashar_alo/core/db/app_database.dart';
import 'package:ashar_alo/core/location/location_engine.dart';
import 'package:ashar_alo/core/location/tracking/break_policy.dart';
import 'package:ashar_alo/core/location/tracking/tracking_provider.dart';
import 'package:ashar_alo/core/media/media.dart';
import 'package:ashar_alo/core/providers.dart';
import 'package:ashar_alo/features/attendance/attendance.dart';
import 'package:ashar_alo/features/location/location.dart';
import 'package:ashar_alo/features/location/src/tracking_health.dart' show trackingProbeStateProvider;

import 'helpers.dart';

class _Probe implements TrackingProbe {
  _Probe(this.value);
  DeviceTrackingProbe value;
  @override
  Future<DeviceTrackingProbe> read() async => value;
}

/// FR-MF-170 / ADR-MF-021 (owner 2026-12-13): a break stops location sampling (the provider and the native service)
/// unless `location.trackDuringBreak`; break end starts it again at once; points already on the phone are still
/// uploaded during the break; the health check does not call a paused break a problem.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const channel = MethodChannel('bd.asharalo.field/permissions');
  late Harness h;
  late FakeTrackingProvider free;
  late List<MethodCall> calls;
  late _Probe probe;
  var buffered = '[]';
  var built = false;

  setUp(() {
    built = false;
    calls = [];
    buffered = '[]';
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(channel, (c) async {
      calls.add(c);
      switch (c.method) {
        case 'readBufferedPoints':
          final b = buffered;
          buffered = '[]';
          return b;
        case 'readBufferedStates':
          return '[]';
        case 'isTrackingAuthFailed':
        case 'isBatteryOptimised':
          return false;
        case 'locationState':
          return {'permission': 'always', 'gpsOn': true, 'batteryOptimized': false};
        default:
          return true;
      }
    });
  });

  tearDown(() async {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(channel, null);
    if (!built) return;
    await Future<void>.delayed(const Duration(milliseconds: 100));
    await h.dispose();
  });

  Future<void> idle([int times = 1]) async {
    for (var i = 0; i < times; i++) {
      await Future<void>.delayed(const Duration(milliseconds: 50));
    }
  }

  Future<void> build({bool trackDuringBreak = false}) async {
    // The device probe says the native service is not running: during a paused break that is expected.
    probe = _Probe(const DeviceTrackingProbe(nativeRunning: false, authFailed: false, batteryOptimised: false));
    h = Harness(extra: [trackingProbeProvider.overrideWithValue(probe)]);
    built = true;
    h.api.trackDuringBreak = trackDuringBreak;
    free = h.read(trackingProvidersProvider).firstWhere((p) => p.id == 'free') as FakeTrackingProvider;
    (h.read(locationEngineProvider) as FakeLocationEngine).noFix = true; // only the points a test emits
    await h.signIn();
    // The app root's wiring: duty / break changes reconcile the tracker.
    h.container.listen(locationBackgroundProvider, (_, _) {});
  }

  LocationTracker tracker() => h.read(locationTrackerProvider);
  AppDatabase db() => h.read(databaseProvider);
  Future<int> queued() async => (await db().select(db().locationQueue).get()).length;
  RawLocation pt(int sec, {double lat = 22.7010}) => RawLocation(t: h.clock.nowUtc().add(Duration(seconds: sec)), lat: lat, lng: 90.3535, acc: 8);
  Iterable<String> methods() => calls.map((c) => c.method);

  /// Waits until the background wiring has seen today's attendance change.
  Future<void> waitFor(bool Function() done) async {
    for (var i = 0; i < 60 && !done(); i++) {
      await idle();
    }
  }

  Future<void> record(AttendanceEventType type) async {
    await h.read(attendanceServiceProvider).record(type, selfie: type == AttendanceEventType.workIn ? testJpeg() : null);
  }

  /// Every attendance event (and the work-in photo) on the server, so points are not held back.
  Future<void> syncAttendance() async {
    await idle();
    h.clock.advance(const Duration(minutes: 1));
    await h.read(mediaServiceProvider).uploadPending();
    await h.read(syncEngineProvider).syncNow();
  }

  Future<void> workIn() async {
    await record(AttendanceEventType.workIn);
    await waitFor(() => free.isRunning);
    expect(free.isRunning, isTrue);
  }

  test('pure rule: a break pauses tracking unless location.trackDuringBreak', () {
    expect(breakPausesTracking(onBreak: true, settings: const {}), isTrue);
    expect(breakPausesTracking(onBreak: true, settings: const {'location.trackDuringBreak': false}), isTrue);
    expect(breakPausesTracking(onBreak: true, settings: const {'location.trackDuringBreak': true}), isFalse);
    expect(breakPausesTracking(onBreak: false, settings: const {}), isFalse);
  });

  test('break start stops sampling and the native service; break end resumes both at once', () async {
    await build();
    expect(h.read(serverSettingsProvider)['location.trackDuringBreak'], false);
    await workIn();
    calls.clear();

    await record(AttendanceEventType.breakStart);
    await waitFor(() => h.read(trackingStatusProvider).paused);
    expect(free.isRunning, isFalse, reason: 'no sampling during the break');
    expect(tracker().isPaused, isTrue);
    expect(h.read(trackingStatusProvider).running, isFalse);
    expect(h.read(trackingStatusProvider).paused, isTrue);
    expect(methods(), contains('stopNativeTracking'));
    expect(methods(), isNot(contains('clearTrackingCredentials')), reason: 'still on duty: the tracking token is kept');

    // Nothing is stored or fetched while paused, also not a one-off fix.
    free.emit(pt(0));
    await tracker().handle(pt(1));
    (h.read(locationEngineProvider) as FakeLocationEngine).noFix = false;
    h.clock.advance(const Duration(minutes: 5));
    await tracker().ensureRecentPoint();
    expect(await queued(), 0);
    // A watchdog wake during the break restarts nothing.
    calls.clear();
    await tracker().onWake('tracking_lost');
    expect(methods(), isNot(contains('startNativeTracking')));
    expect(free.isRunning, isFalse);
    (h.read(locationEngineProvider) as FakeLocationEngine).noFix = true;

    final startsBefore = free.starts;
    await record(AttendanceEventType.breakEnd);
    await waitFor(() => free.isRunning);
    expect(free.isRunning, isTrue, reason: 'break end resumes sampling at once');
    expect(free.starts, startsBefore + 1);
    expect(methods(), contains('startNativeTracking'));
    expect(h.read(trackingStatusProvider).running, isTrue);
    expect(h.read(trackingStatusProvider).paused, isFalse);
    await tracker().handle(pt(0));
    expect(await queued(), 1);
  });

  test('points already on the phone (and buffered by the native service) are still uploaded during the break', () async {
    await build();
    await workIn();
    await syncAttendance();
    h.api.offline = true; // the two points cannot go out yet
    await tracker().handle(pt(0));
    await tracker().handle(pt(30, lat: 22.7013));
    expect(await queued(), 2);

    buffered = jsonEncode([
      {'t': h.clock.nowUtc().add(const Duration(seconds: 45)).toIso8601String(), 'lat': 22.7015, 'lng': 90.3536, 'acc': 9.0},
    ]);
    await record(AttendanceEventType.breakStart);
    await waitFor(() => h.read(trackingStatusProvider).paused);
    await idle(2);
    expect(await queued(), 3, reason: 'native points are imported, nothing is deleted');

    h.api.offline = false;
    await syncAttendance(); // the break start reaches the server
    await tracker().uploadPending();
    expect(await queued(), 0);
    expect(h.api.locationPoints, hasLength(3));
    expect(tracker().isPaused, isTrue, reason: 'uploading does not restart sampling');
    expect(free.isRunning, isFalse);
  });

  test('health: a paused break is not "tracking stopped"; on duty the same probe is', () async {
    await build();
    await workIn();
    await record(AttendanceEventType.breakStart);
    await waitFor(() => h.read(trackingStatusProvider).paused);
    final sub = h.container.listen(trackingIssueProvider, (_, _) {});
    await waitFor(() => h.read(trackingProbeStateProvider).value != null);
    await idle();
    expect(h.read(trackingProbeStateProvider).value!.nativeRunning, isFalse);
    expect(sub.read(), isNull, reason: 'no red state during a paused break');

    // Pure rule: the stopped service only counts as a problem when not on a paused break.
    const stopped = DeviceTrackingProbe(nativeRunning: false);
    expect(trackingIssueFor(onDuty: true, locationOn: true, trackerRunning: false, probe: stopped, breakPaused: true), isNull);
    expect(trackingIssueFor(onDuty: true, locationOn: true, trackerRunning: false, probe: stopped), TrackingIssue.notRunning);
    expect(trackingIssueFor(onDuty: true, locationOn: true, trackerRunning: false, probe: const DeviceTrackingProbe(batteryOptimised: true), breakPaused: true), TrackingIssue.batteryOptimised,
        reason: 'warnings unrelated to the break still show');

    await record(AttendanceEventType.breakEnd);
    await waitFor(() => free.isRunning);
    probe.value = const DeviceTrackingProbe(nativeRunning: false);
    h.container.invalidate(trackingProbeStateProvider);
    await waitFor(() => h.read(trackingProbeStateProvider).value != null);
    await idle();
    expect(sub.read(), TrackingIssue.notRunning, reason: 'back on duty, a stopped native service is a problem again');
    sub.close();
  });

  test('with location.trackDuringBreak the break keeps tracking', () async {
    await build(trackDuringBreak: true);
    await workIn();
    calls.clear();
    await record(AttendanceEventType.breakStart);
    await waitFor(() => h.read(todayAttendanceProvider).value?.status == DayStatus.onBreak);
    await idle(2);
    expect(free.isRunning, isTrue);
    expect(tracker().isPaused, isFalse);
    expect(methods(), isNot(contains('stopNativeTracking')));
    await tracker().handle(pt(0));
    expect(await queued(), 1);
  });

  test('work-out after a paused break stops everything and clears the token', () async {
    await build();
    await workIn();
    await record(AttendanceEventType.breakStart);
    await waitFor(() => h.read(trackingStatusProvider).paused);
    await tracker().reconcile(onDuty: false);
    await idle();
    expect(h.read(trackingStatusProvider).paused, isFalse);
    expect(tracker().isPaused, isFalse);
    expect(methods(), contains('clearTrackingCredentials'));
  });
}
