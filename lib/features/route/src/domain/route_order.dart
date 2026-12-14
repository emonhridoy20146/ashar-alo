import '../../../../core/location/location_engine.dart' show distanceMeters;

/// Pure rules of the day's route sheet (FR-MF-327). They only arrange members the phone already has; nothing is
/// stored or sent, and a position is used only when the caller had one (on duty).

/// One member due today, with the pin when the member has one.
class RouteMember {
  const RouteMember({required this.id, this.lat, this.lng});
  final String id;
  final double? lat;
  final double? lng;

  bool get hasPin => lat != null && lng != null;
}

/// A member's place in the route: the straight-line metres of the leg that ends at the member (from the officer for
/// the first stop, from the previous stop after that), null when the route has no start.
class RouteStop {
  const RouteStop({required this.member, required this.no, this.legM});
  final RouteMember member;

  /// 1-based stop number.
  final int no;
  final int? legM;
}

/// The day's route: members with a pin in visiting order, then those without one (in the order given).
class RoutePlan {
  const RoutePlan({required this.stops, required this.unpinned, required this.sorted});
  final List<RouteStop> stops;
  final List<RouteMember> unpinned;

  /// True when [stops] are ordered by distance (a start was given); false when they keep the given order.
  final bool sorted;

  /// The whole walk in straight lines (sum of legs); null when not [sorted].
  int? get totalM => sorted ? stops.fold<int>(0, (s, x) => s + (x.legM ?? 0)) : null;
}

/// Orders [members] for a walk (FR-MF-327). With a [startLat]/[startLng] (the officer's position, on duty only): the
/// nearest member first, then each time the nearest member not yet visited from the last one (nearest neighbour;
/// ties keep the given order). Without a start: the members with a pin keep the given order and carry no distance.
/// Members without a pin always come last, in the given order.
RoutePlan planRoute(List<RouteMember> members, {double? startLat, double? startLng}) {
  final pinned = [for (final m in members) if (m.hasPin) m];
  final unpinned = [for (final m in members) if (!m.hasPin) m];
  if (startLat == null || startLng == null) {
    return RoutePlan(stops: [for (final (i, m) in pinned.indexed) RouteStop(member: m, no: i + 1)], unpinned: unpinned, sorted: false);
  }
  final left = [...pinned];
  final stops = <RouteStop>[];
  var lat = startLat, lng = startLng;
  while (left.isNotEmpty) {
    var best = 0;
    var bestD = distanceMeters(lat, lng, left[0].lat!, left[0].lng!);
    for (var i = 1; i < left.length; i++) {
      final d = distanceMeters(lat, lng, left[i].lat!, left[i].lng!);
      if (d < bestD) {
        best = i;
        bestD = d;
      }
    }
    final m = left.removeAt(best);
    stops.add(RouteStop(member: m, no: stops.length + 1, legM: bestD));
    lat = m.lat!;
    lng = m.lng!;
  }
  return RoutePlan(stops: stops, unpinned: unpinned, sorted: true);
}

/// Whether the route may read the phone's position now (CLAUDE.md §2.7, FR-MF-170): only on duty, and on a break
/// only when the office keeps tracking during breaks. Off duty, before work-in, after work-out, or on a break that
/// pauses tracking: no location read at all.
bool routeMayLocate({required bool onDuty, required bool onBreak, required bool breakPausesLocation}) => onDuty || (onBreak && !breakPausesLocation);
