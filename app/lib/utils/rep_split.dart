import '../models/models.dart';

/// Longest a single rep may take. A longer one is split into more, shorter
/// reps with the same total work (see [splitLongRep]).
const maxRepMinutes = 120;

/// Whether one rep of [minutesPerRep] minutes is longer than [maxRepMinutes].
bool isRepTooLong(double minutesPerRep) => minutesPerRep > maxRepMinutes;

/// How many reps one rep of [minutesPerRep] becomes: the fewest that keep
/// each at [maxRepMinutes] or less.
int repSplitParts(double minutesPerRep) =>
    (minutesPerRep / maxRepMinutes).ceil().clamp(1, 1 << 30);

/// [m] with each rep split into [repSplitParts] shorter ones: same total
/// work and the same progress. For example "12 libro × 1200 min" becomes
/// "120 1/10 libro × 120 min". A rep of [maxRepMinutes] or less is left
/// alone. A daily limit scales too: "once a day" stays one whole original
/// rep a day.
Metric splitLongRep(Metric m) {
  if (!isRepTooLong(m.timePerAction)) return m;
  final parts = repSplitParts(m.timePerAction);
  final maxPerDay = m.maxRepsPerDay;
  final practice = m.practice;
  return m.copyWith(
    target: m.target * parts,
    current: m.current * parts,
    practice: practice == null ? null : practice * parts,
    timePerAction: m.timePerAction / parts,
    maxRepsPerDay: maxPerDay == null ? null : maxPerDay * parts,
    unit: '1/$parts ${m.unit}'.trim(),
  );
}
