import 'package:flutter/material.dart';
import '../l10n/l10n.dart';
import '../models/models.dart';
import '../theme/app_metrics.dart';

// ═══════════════════════════════════════════════════════════════════════════════
// EXTERNAL EVENT BLOCK WIDGET
// ═══════════════════════════════════════════════════════════════════════════════

/// A read-only tile for a meeting read from one of the user's own calendars
/// (see CalendarSyncService.busyBlocksFor). It sits in the Today timeline
/// next to the plan's blocks but has no done toggle and no menu, and is
/// drawn in slate grey with a calendar icon, an italic title and a lock, so it
/// never passes for a plan block.
class ExternalEventBlock extends StatelessWidget {
  static const double _kFontSize = 13;
  static const double _kSmallFontSize = 11;
  static const double _kLineHeight = 1.25;
  static const double _kOuterLeft = 6;
  static const double _kOuterBottom = 2;
  static const double _kBorderWidth = 3;
  static const double _kHPad = 10;
  static const double _kVPad = 4;
  static const double _kLineGap = 2;

  static const Color kAccent = Color(0xFF7A8699);

  final ExternalBusyBlock event;
  final double height;

  const ExternalEventBlock({
    super.key,
    required this.event,
    required this.height,
  });

  static double _lineHeight(BuildContext context, double fontSize) {
    final painter = TextPainter(
      text: TextSpan(
        text: 'Ag',
        style: DefaultTextStyle.of(context)
            .style
            .merge(TextStyle(fontSize: fontSize, height: _kLineHeight)),
      ),
      textDirection: TextDirection.ltr,
      textScaler: MediaQuery.textScalerOf(context),
    )..layout();
    final h = painter.height;
    painter.dispose();
    return h;
  }

  /// The tile height (including its outer padding): its duration
  /// ([durationHeight]) or, when that is too short, enough for the title
  /// line and the source-calendar line.
  static double heightFor(BuildContext context,
      {required double durationHeight}) {
    final need = _lineHeight(context, _kFontSize) +
        _kLineGap +
        _lineHeight(context, _kSmallFontSize) +
        2 * _kVPad +
        _kOuterBottom;
    return need > durationHeight ? need : durationHeight;
  }

  static String _fmt(DateTime t, bool endOfDay) => endOfDay
      ? '24:00'
      : '${t.hour.toString().padLeft(2, '0')}:'
          '${t.minute.toString().padLeft(2, '0')}';

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cs = Theme.of(context).colorScheme;
    final title = event.title.trim().isNotEmpty
        ? event.title.trim()
        : l10n.todayExternalEventBusy;
    final source = event.calendarName.trim().isNotEmpty
        ? '${event.calendarName.trim()} · ${l10n.todayExternalEventLabel}'
        : l10n.todayExternalEventLabel;
    final time = '${_fmt(event.start, false)} – '
        '${_fmt(event.end, event.endMinute == 1440)}';

    return Padding(
      padding: const EdgeInsets.only(left: _kOuterLeft, bottom: _kOuterBottom),
      child: Semantics(
        label: '$title, $time, $source',
        readOnly: true,
        child: ExcludeSemantics(
          child: Container(
            decoration: BoxDecoration(
              color: cs.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(10),
              // Left edge only, like TimelineBlock: a rounded box can't mix
              // border colours.
              border: const Border(
                left: BorderSide(color: kAccent, width: _kBorderWidth),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                  horizontal: _kHPad, vertical: _kVPad),
              child: ClipRect(
                child: LayoutBuilder(builder: (context, constraints) {
                  final timeStyle = TextStyle(
                    fontSize: _kFontSize,
                    height: _kLineHeight,
                    fontWeight: FontWeight.w500,
                    color: cs.onSurfaceVariant.withValues(alpha: 0.75),
                    fontFeatures: const [FontFeature.tabularFigures()],
                  );
                  // The time sits beside the title when it fits in half the
                  // row. When it doesn't (large text, narrow screen) it
                  // starts the second line instead, so it is never cut and
                  // the tile keeps the two-line height heightFor() measured.
                  final painter = TextPainter(
                    text: TextSpan(
                        text: time,
                        style: DefaultTextStyle.of(context)
                            .style
                            .merge(timeStyle)),
                    textDirection: TextDirection.ltr,
                    textScaler: MediaQuery.textScalerOf(context),
                    maxLines: 1,
                  )..layout();
                  final timeInline =
                      painter.width <= constraints.maxWidth * 0.5;
                  painter.dispose();
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        children: [
                          if (timeInline) ...[
                            Text(time, maxLines: 1, style: timeStyle),
                            const SizedBox(width: AppSpace.sm),
                          ],
                          const Icon(Icons.event_busy,
                              size: 14, color: kAccent),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: _kFontSize,
                                height: _kLineHeight,
                                fontWeight: FontWeight.w600,
                                fontStyle: FontStyle.italic,
                                color: cs.onSurfaceVariant,
                              ),
                            ),
                          ),
                          const SizedBox(width: 6),
                          Icon(Icons.lock_outline,
                              size: 12,
                              color:
                                  cs.onSurfaceVariant.withValues(alpha: 0.55)),
                        ],
                      ),
                      const SizedBox(height: _kLineGap),
                      Text(
                        timeInline ? source : '$time · $source',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: _kSmallFontSize,
                          height: _kLineHeight,
                          color: kAccent,
                        ),
                      ),
                    ],
                  );
                }),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
