import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../l10n/l10n.dart';
import '../models/models.dart';

// ═══════════════════════════════════════════════════════════════════════════════
// TIMELINE BLOCK WIDGET
// ═══════════════════════════════════════════════════════════════════════════════

class TimelineBlock extends StatelessWidget {
  // Layout constants shared by build() and heightFor(), so the measured
  // height always matches what build() actually lays out.
  static const double _kFontSize = 13;
  static const double _kLineHeight = 1.25;
  static const double _kCompactBelow = 48;
  static const double _kOuterLeft = 6;
  static const double _kOuterBottom = 2;
  static const double _kBorderWidth = 3;
  static const double _kHPad = 10;
  static const double _kTimeGap = 8;
  static const double _kIconGap = 6;
  static const double _kToggleGap = 8;
  // Minimum tap target for the done toggle (Material's 48 dp).
  static const double _kToggleHit = 48;
  static const double _kStackedGap = 2;
  // Below this much room beside the time and icon (a narrow screen or a
  // large system font), the title moves to its own line under them.
  static const double _kMinInlineTitleWidth = 96;
  // Titles are read at a glance: longer ones end in "…"; the long-press
  // menu shows the whole text.
  static const int _kMaxTitleLines = 2;
  // A goal-linked tile's "Goal · Indicator" line under the title.
  static const double _kCaptionFontSize = 11;
  static const StrutStyle _kStrut = StrutStyle(
    fontSize: _kFontSize,
    height: _kLineHeight,
    forceStrutHeight: true,
  );

  final DayBlock block;
  final bool isDone;
  final double height;
  final VoidCallback onToggleDone;
  final void Function(String) onQuickAdjust;

  /// "Move to later": replans the rest of the day with the app's rules.
  final VoidCallback onMoveLater;

  /// The owning goal's color, name and indicator name; all null for a block
  /// with no goal (and for a free block).
  final Color? goalColor;
  final String? goalName;
  final String? indicatorName;

  const TimelineBlock({
    super.key,
    required this.block,
    required this.isDone,
    required this.height,
    required this.onToggleDone,
    required this.onQuickAdjust,
    required this.onMoveLater,
    this.goalColor,
    this.goalName,
    this.indicatorName,
  });

  static double _vPad(bool compact) => compact ? 4 : 8;
  static double _toggleSize(bool compact) => compact ? 18 : 22;

  static String _label(BuildContext context, DayBlock block) =>
      block.description.isNotEmpty
          ? block.description
          : block.action.localized(context.l10n);

  static String _timeRange(DayBlock block) =>
      '${_fmt(block.start)} – ${_fmt(block.end)}';

  /// What a screen reader says for the whole block: time range, title,
  /// goal caption and, when done, "Done". The done toggle is its own
  /// checkable node, so its state is not repeated here otherwise.
  static String _semanticsLabel(
      BuildContext context, DayBlock block, bool isDone, String? caption) {
    return [
      _timeRange(block),
      _label(context, block),
      if (caption != null) caption,
      if (!block.isFree && isDone) context.l10n.guideDone,
    ].join(', ');
  }

  /// Text on a done block is dimmed to half the secondary text colour.
  static Color _doneColor(BuildContext context) =>
      Theme.of(context).colorScheme.onSurfaceVariant.withValues(alpha: 0.5);

  static TextStyle _timeStyle(BuildContext context, bool isDone) => TextStyle(
        fontSize: _kFontSize,
        fontWeight: FontWeight.w500,
        color: isDone
            ? _doneColor(context)
            : Theme.of(context).colorScheme.onSurfaceVariant,
        fontFeatures: const [FontFeature.tabularFigures()],
      );

  static TextStyle _titleStyle(BuildContext context, bool isDone) => TextStyle(
        fontSize: _kFontSize,
        fontWeight: FontWeight.w600,
        color: isDone
            ? _doneColor(context)
            : Theme.of(context).colorScheme.onSurface,
        decoration: isDone ? TextDecoration.lineThrough : null,
      );

  static TextStyle _captionStyle(BuildContext context, bool isDone) =>
      TextStyle(
        fontSize: _kCaptionFontSize,
        fontWeight: FontWeight.w500,
        color: isDone
            ? _doneColor(context)
            : Theme.of(context).colorScheme.onSurfaceVariant,
        decoration: isDone ? TextDecoration.lineThrough : null,
      );

  /// "Goal · Indicator" for a goal-linked block (just the goal when it has
  /// no indicator); null for a block with no goal.
  static String? _goalCaption(String? goalName, String? indicatorName) {
    if (goalName == null || goalName.isEmpty) return null;
    return indicatorName == null || indicatorName.isEmpty
        ? goalName
        : '$goalName · $indicatorName';
  }

  /// Height of the caption line when it is [contentWidth] wide (one line,
  /// plus the gap above it).
  static double _captionHeight(
      BuildContext context, String caption, double contentWidth) {
    final text = _measure(context, caption, _captionStyle(context, false),
        contentWidth > 1 ? contentWidth : 1, 1);
    return _kStackedGap + text.height;
  }

  static Size _measure(BuildContext context, String text, TextStyle style,
      [double maxWidth = double.infinity, int? maxLines]) {
    final painter = TextPainter(
      text: TextSpan(
          text: text, style: DefaultTextStyle.of(context).style.merge(style)),
      textDirection: TextDirection.ltr,
      textScaler: MediaQuery.textScalerOf(context),
      strutStyle: _kStrut,
      maxLines: maxLines,
      ellipsis: maxLines == null ? null : '…',
    )..layout(maxWidth: maxWidth);
    final size = painter.size;
    painter.dispose();
    return size;
  }

  /// Width taken by the time range, the icon and the gaps after them when
  /// the title sits beside them.
  static double _prefixWidth(BuildContext context, DayBlock block) =>
      _measure(context, _timeRange(block), _timeStyle(context, false)).width +
      _kTimeGap +
      _measure(
              context, block.action.icon, const TextStyle(fontSize: _kFontSize))
          .width +
      _kIconGap;

  /// Height of the text area when it is [contentWidth] wide (the tile minus
  /// its padding, border and done toggle).
  static double _textHeight(
      BuildContext context, DayBlock block, double contentWidth) {
    final prefix = _prefixWidth(context, block);
    final lineHeight =
        _measure(context, _timeRange(block), _timeStyle(context, false)).height;
    final inlineWidth = contentWidth - prefix;
    if (inlineWidth >= _kMinInlineTitleWidth) {
      final title = _measure(context, _label(context, block),
          _titleStyle(context, false), inlineWidth, _kMaxTitleLines);
      return title.height > lineHeight ? title.height : lineHeight;
    }
    final title = _measure(
        context,
        _label(context, block),
        _titleStyle(context, false),
        contentWidth > 1 ? contentWidth : 1,
        _kMaxTitleLines);
    return lineHeight + _kStackedGap + title.height;
  }

  /// The tile height (including its outer padding) [block] needs to show its
  /// title (up to [_kMaxTitleLines]) when the tile is [width] wide -- never less than
  /// [durationHeight], the height its duration alone would give it.
  static double heightFor(
    BuildContext context,
    DayBlock block, {
    required double width,
    required double durationHeight,
    String? goalName,
    String? indicatorName,
  }) {
    final caption = _goalCaption(goalName, indicatorName);
    double need(bool compact) {
      final contentWidth = width -
          _kOuterLeft -
          _kBorderWidth -
          2 * _kHPad -
          (block.isFree ? 0 : _kToggleGap + _kToggleHit);
      var content = _textHeight(context, block, contentWidth);
      if (caption != null) {
        content += _captionHeight(context, caption, contentWidth);
      }
      if (!block.isFree && _kToggleHit > content) content = _kToggleHit;
      return content + 2 * _vPad(compact) + _kOuterBottom;
    }

    // Compact (tighter padding) applies below _kCompactBelow, so pick the
    // variant build() will actually use at the resulting height.
    if (durationHeight >= _kCompactBelow) {
      final full = need(false);
      return full > durationHeight ? full : durationHeight;
    }
    final compact = need(true);
    if (compact < _kCompactBelow) {
      return compact > durationHeight ? compact : durationHeight;
    }
    return need(false);
  }

  @override
  Widget build(BuildContext context) {
    // A goal-linked block takes its goal's color; others keep the action's.
    final color = goalColor ?? block.action.color;
    final caption = _goalCaption(goalName, indicatorName);
    final isCompact = height < _kCompactBelow;
    final opacity = isDone ? 0.38 : 1.0;
    final toggleSize = _toggleSize(isCompact);
    final cs = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.only(left: _kOuterLeft, bottom: _kOuterBottom),
      child: Opacity(
        opacity: opacity,
        child: Semantics(
          container: true,
          label: _semanticsLabel(context, block, isDone, caption),
          onTap: block.isFree ? null : onToggleDone,
          onLongPress: () => _showBlockMenu(context),
          child: GestureDetector(
            // Tapping anywhere on the block marks it done, like its circle
            // (free blocks have no done state). Long-press opens the menu.
            onTap: block.isFree ? null : onToggleDone,
            onLongPress: () => _showBlockMenu(context),
            child: Container(
              decoration: BoxDecoration(
                color: block.isFree
                    ? cs.surface
                    : color.withAlpha(isDone ? 15 : 25),
                borderRadius: BorderRadius.circular(10),
                border: Border(
                  left: BorderSide(
                    color: block.isFree
                        ? cs.outlineVariant
                        : color.withAlpha(isDone ? 80 : 180),
                    width: _kBorderWidth,
                  ),
                ),
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: _kHPad, vertical: _vPad(isCompact)),
                // TodayScreen sizes the tile with heightFor(), so the full
                // title fits; the clip only guards against a stray pixel of
                // rounding.
                child: ClipRect(
                  child: Row(
                    children: [
                      Expanded(
                        child: ExcludeSemantics(child:
                            LayoutBuilder(builder: (context, constraints) {
                          final prefix = Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                _timeRange(block),
                                strutStyle: _kStrut,
                                style: _timeStyle(context, isDone),
                              ),
                              const SizedBox(width: _kTimeGap),
                              Text(
                                block.action.icon,
                                strutStyle: _kStrut,
                                style: const TextStyle(fontSize: _kFontSize),
                              ),
                              const SizedBox(width: _kIconGap),
                            ],
                          );
                          final title = Text(
                            _label(context, block),
                            strutStyle: _kStrut,
                            style: _titleStyle(context, isDone),
                            maxLines: _kMaxTitleLines,
                            overflow: TextOverflow.ellipsis,
                          );
                          final inlineWidth = constraints.maxWidth -
                              _prefixWidth(context, block);
                          final head = inlineWidth >= _kMinInlineTitleWidth
                              ? Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [prefix, Expanded(child: title)],
                                )
                              : Column(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    // Clipped rather than overflowing if even
                                    // the time alone is wider than the tile.
                                    ClipRect(
                                      child: SingleChildScrollView(
                                        scrollDirection: Axis.horizontal,
                                        physics:
                                            const NeverScrollableScrollPhysics(),
                                        child: prefix,
                                      ),
                                    ),
                                    const SizedBox(height: _kStackedGap),
                                    title,
                                  ],
                                );
                          if (caption == null) return head;
                          // Goal-linked tiles name their goal and indicator
                          // on a line under the title.
                          return Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              head,
                              const SizedBox(height: _kStackedGap),
                              Text(
                                caption,
                                strutStyle: _kStrut,
                                style: _captionStyle(context, isDone),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          );
                        })),
                      ),
                      // Done toggle
                      if (!block.isFree) ...[
                        const SizedBox(width: _kToggleGap),
                        Semantics(
                          container: true,
                          checked: isDone,
                          label: context.l10n.blockMarkDone,
                          onTap: onToggleDone,
                          child: GestureDetector(
                            // The whole 48 dp square is the target, not just
                            // the drawn circle.
                            behavior: HitTestBehavior.opaque,
                            onTap: onToggleDone,
                            child: SizedBox.square(
                              dimension: _kToggleHit,
                              child: Center(
                                child: AnimatedContainer(
                                  duration: const Duration(milliseconds: 200),
                                  width: toggleSize,
                                  height: toggleSize,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: isDone
                                        ? color.withAlpha(200)
                                        : Colors.transparent,
                                    border: Border.all(
                                      color: isDone ? color : cs.outline,
                                      width: 1.5,
                                    ),
                                  ),
                                  child: isDone
                                      ? ExcludeSemantics(
                                          child: Icon(Icons.check,
                                              size: toggleSize * 0.6,
                                              color: cs.onPrimary))
                                      : null,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _showBlockMenu(BuildContext context) {
    HapticFeedback.mediumImpact();
    // FIX (cycle #35): shared with the Text below and the two quick-adjust
    // request strings, instead of each of the latter two building their
    // request text straight from `block.description` -- a free/gap block
    // with no description used to send a malformed `Mueve "" a más tarde`
    // request to the AI, unlike the tile's own visible text, which already
    // fell back to the action label.
    final l = context.l10n;
    final cs = Theme.of(context).colorScheme;
    final label = _label(context, block);
    showModalBottomSheet(
      context: context,
      backgroundColor: cs.surface,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 8),
            Container(
              width: 36,
              height: 4,
              decoration: BoxDecoration(
                color: cs.outline,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                label,
                style:
                    const TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
              ),
            ),
            const SizedBox(height: 4),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                _timeRange(block),
                style: TextStyle(
                    fontSize: 12,
                    color: cs.onSurfaceVariant.withValues(alpha: 0.7)),
              ),
            ),
            const SizedBox(height: 16),
            Divider(color: cs.outlineVariant, height: 1),
            // Free blocks have no inline done-toggle either (see build()
            // above) -- offering it only here let a free block's index be
            // marked done in TodayScreen._doneBlocks even though it's never
            // counted in _progressSummary's total, inflating the "X de Y
            // bloques" count past 100%.
            if (!block.isFree)
              _menuItem(ctx, Icons.check_circle_outline, l.blockMarkDone,
                  () => onToggleDone()),
            _menuItem(ctx, Icons.schedule, l.blockMoveLater, onMoveLater),
            _menuItem(ctx, Icons.skip_next_outlined, l.blockSkip,
                () => onQuickAdjust(l.blockSkipRequest(label))),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  Widget _menuItem(
      BuildContext ctx, IconData icon, String label, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon,
          size: 20, color: Theme.of(ctx).colorScheme.onSurfaceVariant),
      title: Text(label, style: const TextStyle(fontSize: 14)),
      onTap: () {
        Navigator.pop(ctx);
        onTap();
      },
    );
  }

  static String _fmt(TimeOfDay t) =>
      '${t.hour}:${t.minute.toString().padLeft(2, '0')}';
}

// ═══════════════════════════════════════════════════════════════════════════════
// NOW INDICATOR
// ═══════════════════════════════════════════════════════════════════════════════

class NowIndicator extends StatelessWidget {
  const NowIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    // Decorative: the timeline already announces each block.
    final now = Theme.of(context).colorScheme.error;
    return ExcludeSemantics(
        child: Row(
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(
            color: now,
            shape: BoxShape.circle,
          ),
        ),
        Expanded(
          child: Container(
            height: 2,
            color: now,
          ),
        ),
      ],
    ));
  }
}
