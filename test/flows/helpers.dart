import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:flutter_riverpod/misc.dart' show Override, ProviderListenable;
import 'package:ashar_alo/app/bootstrap.dart';
import 'package:ashar_alo/core/providers.dart';
import 'package:ashar_alo/core/api/fake/fake_field_api.dart';
import 'package:ashar_alo/core/notifications/reminders.dart';
import 'package:ashar_alo/core/settings/ui_prefs.dart';
import 'package:ashar_alo/core/time/clock.dart';
import 'package:ashar_alo/features/auth/auth.dart';
import 'package:ashar_alo/features/auth/src/session_controller.dart'
    show pinHasherProvider;
import 'package:ashar_alo/core/auth/pin.dart';
import 'package:ashar_alo/core/location/gps_status.dart';
import 'package:ashar_alo/features/onboarding/onboarding.dart';

/// A small camera-like JPEG for selfie / photo tests.
Uint8List testJpeg() =>
    Uint8List.fromList(img.encodeJpg(img.Image(width: 64, height: 48)));

/// 10:00 Dhaka on 15 Nov 2026.
DateTime get testNow => DateTime.utc(2026, 11, 15, 4);

const _geolocatorChannel = MethodChannel('flutter.baseflow.com/geolocator');

void _installGeolocatorMock() {
  TestWidgetsFlutterBinding.ensureInitialized();
  TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
      .setMockMethodCallHandler(
        _geolocatorChannel,
        (call) async => switch (call.method) {
          'isLocationServiceEnabled' => true,
          // 3 = "Allow all the time": duty needs it (FR-M-090, location gate).
          'checkPermission' || 'requestPermission' => 3,
          _ => throw UnsupportedError(
            'Unexpected Geolocator method in tests: ${call.method}',
          ),
        },
      );
}

class Harness {
  Harness({List<Override> extra = const []})
    : clock = FixedClock(testNow),
      reminders = MemoryReminderScheduler() {
    _installGeolocatorMock();
    api = FakeFieldApi(clock: clock, latency: Duration.zero);
    container = buildTestContainer(
      clock: clock,
      api: api,
      extra: [
        reminderSchedulerProvider.overrideWithValue(reminders),
        gpsStatusStreamProvider.overrideWithValue(const Stream<bool>.empty()),
        permissionRequesterProvider.overrideWithValue(AlwaysGrantRequester()),
        // Fewer PBKDF2 rounds keep tests fast; production uses 60 000.
        pinHasherProvider.overrideWithValue(const PinHasher(iterations: 1000)),
        ...extra,
      ],
    );
  }

  final FixedClock clock;
  final MemoryReminderScheduler reminders;
  late final FakeFieldApi api;
  late final ProviderContainer container;

  T read<T>(ProviderListenable<T> p) => container.read(p);

  /// Full first-run: login → new password → PIN → consent → primer → bootstrap.
  /// [phone] `FakeFieldApi.demoManagerPhone` signs in the demo branch manager (office keys) instead of the officer.
  Future<void> signIn({String phone = '01712345678'}) async {
    await container
        .read(uiPrefsProvider.notifier)
        .update(const UiPrefs(language: 'bn'));
    final s = container.read(sessionProvider.notifier);
    await s.restore();
    await s.login(phone, 'demo1234');
    await s.changePassword('demo1234', 'newpass123');
    await s.setPin('2580');
    await s.acceptConsent();
    await s.finishPrimer();
    await s.runBootstrap();
    // The snapshot continues in the background after its first page; tests start from a complete one.
    await container.read(syncEngineProvider).idle;
    // FR-MF-325: the office's map choice is asked after the first snapshot; tests start once it has answered.
    await container.read(mapConfigLoadProvider);
  }

  Future<void> dispose() async {
    await container.read(databaseProvider).close();
    container.dispose();
  }
}
