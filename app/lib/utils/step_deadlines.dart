/// Deadlines for the steps of a step-by-step objective, one per entry of
/// [workMinutes] (each step's total work), splitting the days from [from]
/// to [to] in proportion to that work. The last step is due on [to]; every
/// step gets at least a day after the one before it when there's room.
List<DateTime> splitStepDeadlines(
    DateTime from, DateTime to, List<double> workMinutes) {
  // Counted in UTC calendar days, so a clock change in between can't make a
  // day 23 hours long and lose it to `inDays`' truncation.
  final totalDays = DateTime.utc(to.year, to.month, to.day)
      .difference(DateTime.utc(from.year, from.month, from.day))
      .inDays;
  final totalWork = workMinutes.fold(0.0, (s, w) => s + w);
  final result = <DateTime>[];
  var done = 0.0;
  var previous = 0;
  for (var i = 0; i < workMinutes.length; i++) {
    done += totalWork > 0 ? workMinutes[i] : 1;
    final share = done / (totalWork > 0 ? totalWork : workMinutes.length);
    var days =
        i == workMinutes.length - 1 ? totalDays : (totalDays * share).round();
    if (days <= previous && previous < totalDays) days = previous + 1;
    if (days > totalDays) days = totalDays;
    previous = days;
    // Calendar days, not 24-hour Durations, so a clock change can't shift
    // a deadline to 23:00 the day before.
    result.add(DateTime(from.year, from.month, from.day + days));
  }
  return result;
}
