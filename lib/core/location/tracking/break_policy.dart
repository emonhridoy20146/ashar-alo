/// FR-MF-170 (owner 2026-12-13, ADR-MF-021): location sampling stops during a break and starts again at break end,
/// unless the office turned on `mf.location.trackDuringBreak` (read as `location.trackDuringBreak`, default false;
/// the server also stores break points only with it). Points already on the phone are still uploaded.
bool trackDuringBreak(Map<String, dynamic> settings) => settings['location.trackDuringBreak'] == true;

/// True while the staff member is on a break and sampling is paused for it.
bool breakPausesTracking({required bool onBreak, required Map<String, dynamic> settings}) => onBreak && !trackDuringBreak(settings);
