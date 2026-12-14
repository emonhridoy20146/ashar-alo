import 'package:ashar_alo/core/location/location_engine.dart';
import 'package:ashar_alo/features/route/src/domain/route_order.dart';
import 'package:flutter_test/flutter_test.dart';

/// FR-MF-327: the order of the day's route.
void main() {
  // A line of members going east from the start, ~1.1 km a step at this latitude (0.01° of longitude ≈ 1,031 m).
  const start = (lat: 22.16, lng: 90.40);
  RouteMember at(String id, double dLng) => RouteMember(id: id, lat: start.lat, lng: start.lng + dLng);

  test('nearest neighbour from the start: always the closest member not yet visited', () {
    final members = [at('far', 0.05), at('near', 0.01), at('mid', 0.03), at('west', -0.015)];
    final plan = planRoute(members, startLat: start.lat, startLng: start.lng);
    expect(plan.sorted, isTrue);
    // near (1.0 km) → west would be 2.6 km back, mid is 2.1 km on: mid → far → west.
    expect([for (final s in plan.stops) s.member.id], ['near', 'mid', 'far', 'west']);
    expect([for (final s in plan.stops) s.no], [1, 2, 3, 4]);
    expect(plan.stops.first.legM, distanceMeters(start.lat, start.lng, start.lat, start.lng + 0.01));
    expect(plan.stops[1].legM, distanceMeters(start.lat, start.lng + 0.01, start.lat, start.lng + 0.03));
    expect(plan.totalM, plan.stops.fold<int>(0, (s, x) => s + x.legM!));
  });

  test('ties keep the given order', () {
    final plan = planRoute([at('a', 0.01), at('b', -0.01)], startLat: start.lat, startLng: start.lng);
    expect(plan.stops.first.member.id, 'a');
  });

  test('without a start (off duty): the given order, no distances, no total', () {
    final members = [at('far', 0.05), at('near', 0.01)];
    final plan = planRoute(members);
    expect(plan.sorted, isFalse);
    expect([for (final s in plan.stops) s.member.id], ['far', 'near']);
    expect(plan.stops.every((s) => s.legM == null), isTrue);
    expect(plan.totalM, isNull);
    // Half a start is no start.
    expect(planRoute(members, startLat: start.lat).sorted, isFalse);
  });

  test('members without a pin come last in the given order, sorted or not', () {
    final members = [const RouteMember(id: 'x'), at('p', 0.02), const RouteMember(id: 'y', lat: 22.1), at('q', 0.01)];
    for (final plan in [planRoute(members, startLat: start.lat, startLng: start.lng), planRoute(members)]) {
      expect([for (final m in plan.unpinned) m.id], ['x', 'y']);
      expect(plan.stops.map((s) => s.member.id).toSet(), {'p', 'q'});
    }
  });

  test('nobody due: an empty plan', () {
    final plan = planRoute(const [], startLat: start.lat, startLng: start.lng);
    expect(plan.stops, isEmpty);
    expect(plan.unpinned, isEmpty);
    expect(plan.totalM, 0);
  });

  test('location only on duty, or on a break the office keeps tracking', () {
    expect(routeMayLocate(onDuty: true, onBreak: false, breakPausesLocation: true), isTrue);
    expect(routeMayLocate(onDuty: false, onBreak: true, breakPausesLocation: false), isTrue);
    expect(routeMayLocate(onDuty: false, onBreak: true, breakPausesLocation: true), isFalse);
    expect(routeMayLocate(onDuty: false, onBreak: false, breakPausesLocation: false), isFalse);
  });
}
