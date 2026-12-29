import 'dart:math' as math;
import 'dart:ui' show PathMetric;

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../db/daos/objective_dao.dart';
import '../db/daos/user_config_dao.dart';
import '../db/repository.dart';
import '../l10n/l10n.dart';
import '../models/models.dart';
import '../services/ai_service.dart';
import '../services/calendar_engine/goal_indicators.dart';
import '../theme/app_metrics.dart';
import '../utils/number_input.dart';
import '../widgets/sheet_scaffold.dart';

/// A goal as roots that keep joining until they make it, which the user can
/// move around in. Each indicator is a root: its steps
/// ([Metric.milestones], then its target) run upwards from the bottom.
/// Roots meet in joins ([Metric.groups]: "First semester passed"), joins
/// meet in bigger joins, and the last ones meet in the goal at the top.
/// A step lights up in the goal's colour once its indicator reaches it, and
/// a join once everything under it has.
///
/// In a step-by-step goal ([Objective.sequential]) the indicators still to
/// come are locked. Indicators without milestones, or a goal whose roots
/// don't join yet, get a banner that offers to make them with the AI.
class GoalTreeScreen extends StatefulWidget {
  final Objective objective;
  final AiService? aiService;
  final ObjectiveDao? objectiveDao;
  final UserConfigDao? userConfigDao;

  const GoalTreeScreen({
    super.key,
    required this.objective,
    this.aiService,
    this.objectiveDao,
    this.userConfigDao,
  });

  @override
  State<GoalTreeScreen> createState() => _GoalTreeScreenState();
}

enum _NodeKind { step, join, goal }

enum _NodeState { reached, current, ahead, locked }

class _TreeNode {
  final _NodeKind kind;
  final String title;
  final Metric? metric;

  /// The indicator's count at which this step is reached.
  final double at;

  /// Where the step before it on its root was reached (0 for the first).
  final double from;
  _NodeState state;

  /// The indicator's name, shown above the title on the top step of its
  /// root (where it joins), so every root says what it is.
  final String? caption;

  /// What joins into this node from below: the step before on its root, or
  /// the roots and joins that meet here.
  final List<_TreeNode> children = [];

  /// How far a join or the goal is, 0–100.
  int percent = 0;

  /// For a part right under the goal (an indicator, see [GoalIndicators]):
  /// its date, or how far behind it is when [behind].
  String? status;
  bool behind = false;

  Offset center = Offset.zero;

  /// The height of the title block under the node, measured in [_layout].
  double labelHeight = 0;

  _TreeNode({
    required this.kind,
    required this.title,
    required this.state,
    this.metric,
    this.caption,
    this.at = 0,
    this.from = 0,
  });

  double get size => switch (kind) {
        _NodeKind.goal => _GoalTreeScreenState._goalSize,
        _NodeKind.join => _GoalTreeScreenState._joinSize,
        _NodeKind.step => _GoalTreeScreenState._nodeSize,
      };

  /// Where a root leaves the node upwards: the top of its circle.
  Offset get top => Offset(center.dx, center.dy - size / 2);

  /// Where a root comes into the node from below: under its title, so no
  /// line ever runs through the text.
  Offset get underLabel =>
      Offset(center.dx, center.dy + size / 2 + AppSpace.xs + labelHeight);

  /// How far the indicator is from the step before to this one, 0–1.
  double get progress {
    final m = metric;
    if (m == null || at <= from) return state == _NodeState.reached ? 1 : 0;
    return ((m.current - from) / (at - from)).clamp(0.0, 1.0);
  }

  /// The indicators of the roots under this node (itself included).
  Iterable<Metric> get metrics sync* {
    final m = metric;
    if (m != null) {
      yield m;
      return;
    }
    for (final c in children) {
      yield* c.metrics;
    }
  }
}

class _Edge {
  final _TreeNode from;
  final _TreeNode to;
  final Path path;
  const _Edge(this.from, this.to, this.path);
}

class _GoalTreeScreenState extends State<GoalTreeScreen> {
  final _transform = TransformationController();
  Size? _laidOutFor;
  late Objective _objective = widget.objective;
  bool _generating = false;
  bool _moved = false;

  /// Indicators whose root has no milestones yet.
  List<Metric> get _withoutPath => [
        for (final m in _objective.metrics)
          if (m.milestones.isEmpty && m.id != null) m
      ];

  /// Whether the roots should join before the goal but don't yet: with
  /// three indicators or more, none of them in a join.
  bool get _withoutJoins =>
      _objective.metrics.where((m) => m.id != null).length >= 3 &&
      _objective.metrics.every((m) => m.groups.isEmpty);

  /// Asks the AI for what's missing (the milestones of indicators without
  /// any, and the joins when there are none), saves it and shows it. With
  /// [all] ("Regenerate path") every indicator gets new milestones and the
  /// joins are made again.
  Future<void> _generatePath({bool all = false}) async {
    final l = context.l10n;
    final locale = Localizations.localeOf(context);
    final messenger = ScaffoldMessenger.of(context);
    final ai = widget.aiService ?? AiService();
    final dao = widget.objectiveDao ?? Repository.instance.objective;
    setState(() => _generating = true);
    Object? failure;
    var made = false;
    try {
      final cfg = await (widget.userConfigDao ?? Repository.instance.userConfig)
          .getConfig();
      if (all || _withoutPath.isNotEmpty) {
        try {
          final found = await ai.generateMilestones(
            objective:
                all ? _objective : _objective.copyWith(metrics: _withoutPath),
            cfg: cfg,
            locale: locale,
          );
          await dao.setMilestones(found);
          made = true;
          if (mounted) {
            setState(() => _objective = _objective.copyWith(metrics: [
                  for (final m in _objective.metrics)
                    found.containsKey(m.id)
                        ? m.copyWith(milestones: found[m.id])
                        : m
                ]));
          }
        } catch (e) {
          failure = e;
        }
      }
      if (mounted && (all || _withoutJoins)) {
        try {
          final groups = await ai.generateGroups(
              objective: _objective, cfg: cfg, locale: locale);
          await dao.setGroups(groups);
          made = true;
          if (mounted) {
            setState(() => _objective = _objective.copyWith(metrics: [
                  for (final m in _objective.metrics)
                    groups.containsKey(m.id)
                        ? m.copyWith(groups: groups[m.id])
                        : m
                ]));
          }
        } catch (e) {
          failure ??= e;
        }
      }
    } catch (e) {
      failure = e;
    }
    if (!mounted) return;
    setState(() {
      _generating = false;
      if (made) _laidOutFor = null; // open again on where the user is
    });
    messenger.showSnackBar(SnackBar(
        content: Text(failure != null
            ? AiService.describeError(failure, l)
            : l.goalTreeGenerated)));
  }

  static const _nodeSize = 56.0;
  static const _joinSize = 68.0;
  static const _goalSize = 88.0;
  static const _labelWidth = 128.0;
  static const _columnWidth = 140.0;
  static const _pad = 48.0;

  /// The empty band under each row's titles. Roots only bend there, on
  /// their way into a node of the row above, so a line never crosses
  /// another root or runs through a title.
  static const _bendHeight = 72.0;

  @override
  void dispose() {
    _transform.dispose();
    super.dispose();
  }

  /// The steps of [m]'s root, from the bottom: its milestones, then its
  /// target when no milestone is already there. Each holds the one below.
  List<_TreeNode> _root(Metric m, {required bool locked}) {
    final points = [
      for (final s in m.milestones)
        if (s.at < m.target) (s.at, s.title),
      (
        m.target,
        m.milestones.where((s) => s.at >= m.target).firstOrNull?.title ??
            m.name,
      ),
    ];
    final nodes = <_TreeNode>[];
    var from = 0.0;
    var currentGiven = false;
    for (final (i, (at, title)) in points.indexed) {
      final reached = m.current >= at;
      final state = reached
          ? _NodeState.reached
          : locked
              ? _NodeState.locked
              : currentGiven
                  ? _NodeState.ahead
                  : _NodeState.current;
      if (state == _NodeState.current) currentGiven = true;
      final node = _TreeNode(
        kind: _NodeKind.step,
        title: title,
        state: state,
        metric: m,
        // A one-step root is a part of the breakdown: its title already
        // says what to do, so the indicator's name would only repeat it.
        caption: i == points.length - 1 && points.length > 1 && title != m.name
            ? m.name
            : null,
        at: at,
        from: from,
      );
      if (nodes.isNotEmpty) node.children.add(nodes.last);
      nodes.add(node);
      from = at;
    }
    return nodes;
  }

  /// The goal with everything under it: each indicator's root, hung from
  /// the joins it names ([Metric.groups], nearest first), which hang from
  /// the goal. Indicators naming the same joins meet in the same nodes.
  _TreeNode _build(Objective o) {
    final reachedGoal = o.outcome == ObjectiveOutcome.achieved ||
        (o.metrics.isNotEmpty && o.metrics.every((m) => m.isDone));
    final goal = _TreeNode(
      kind: _NodeKind.goal,
      title: o.name,
      state: reachedGoal ? _NodeState.reached : _NodeState.ahead,
    )..percent = (o.progressPct * 100).round();
    final joins = <String, _TreeNode>{};
    for (final m in o.metrics) {
      var parent = goal;
      var key = '';
      for (final g in m.groups.reversed) {
        key = '$key/${g.toLowerCase()}';
        parent = joins.putIfAbsent(key, () {
          final join = _TreeNode(
              kind: _NodeKind.join, title: g, state: _NodeState.ahead);
          parent.children.add(join);
          return join;
        });
      }
      parent.children.add(_root(m, locked: o.isLocked(m)).last);
    }
    // A join is reached when everything under it is, locked when all of it
    // is, and current once anything under it is being worked on.
    void settle(_TreeNode n) {
      for (final c in n.children) {
        settle(c);
      }
      if (n.kind != _NodeKind.join) return;
      final states = n.children.map((c) => c.state);
      n.state = states.every((s) => s == _NodeState.reached)
          ? _NodeState.reached
          : states.every((s) => s == _NodeState.locked)
              ? _NodeState.locked
              : states.any(
                      (s) => s == _NodeState.current || s == _NodeState.reached)
                  ? _NodeState.current
                  : _NodeState.ahead;
      // Each part counts as much as the time it takes, so a short job
      // done doesn't fill half a join of long practice.
      final ms = n.metrics.toList();
      double weight(Metric m) {
        final w = m.minutesForReps(0, m.target);
        return w.isFinite && w > 0 ? w : 1;
      }

      final total = ms.fold(0.0, (t, m) => t + weight(m));
      n.percent = ms.isEmpty
          ? 0
          : (ms.fold(0.0, (t, m) => t + weight(m) * m.progressPct) /
                  total *
                  100)
              .round();
    }

    settle(goal);

    // The parts right under the goal are its indicators: each says its
    // date, or how far behind it is.
    final l = context.l10n;
    final today = DateTime.now();
    final dates = DateFormat.MMMd(context.dateLocale);
    for (final c in goal.children) {
      final first = c.metrics.firstOrNull;
      if (first == null) continue;
      final i = GoalIndicators.forMetric(o, first, today);
      if (i == null || i.isDone) continue;
      if (c.kind == _NodeKind.join) c.percent = (i.progress * 100).round();
      c.behind = i.isBehind;
      c.status = i.isBehind
          ? l.indicatorBehindBy(i.behindPercent)
          : l.indicatorBy(dates.format(i.deadline));
    }
    return goal;
  }

  /// Lays the tree out in a viewport of [view], with each node's title
  /// block [labelHeight] tall: returns the nodes, the edges and the canvas
  /// size.
  ///
  /// The goal is on the top row. Every node sits as many rows above the
  /// bottom as the longest root under it, so all roots start on the bottom
  /// row and meet further up. Each first step gets a column of its own, in
  /// order, and a node sits halfway over what joins into it, so the parts
  /// of a join never overlap another's. A root runs straight up its column
  /// and bends only in the band under the row it joins.
  (List<_TreeNode>, List<_Edge>, Size) _layout(
      Objective o, Size view, double Function(_TreeNode) labelHeight) {
    final goal = _build(o);
    final nodes = <_TreeNode>[];
    final level = <_TreeNode, int>{};
    int measure(_TreeNode n) {
      nodes.add(n);
      n.labelHeight = labelHeight(n);
      var h = -1;
      for (final c in n.children) {
        h = math.max(h, measure(c));
      }
      return level[n] = h + 1;
    }

    final rows = measure(goal) + 1; // row 0 at the top: the goal
    double block(_TreeNode n) => n.size + AppSpace.xs + n.labelHeight;
    // Every row but the goal's is as tall as its tallest node.
    final rowBlock = List<double>.filled(rows, 0);
    for (final n in nodes) {
      final r = rows - 1 - level[n]!;
      rowBlock[r] = math.max(rowBlock[r], block(n));
    }
    final rowTop = <double>[_pad];
    for (var r = 1; r < rows; r++) {
      rowTop.add(rowTop[r - 1] + rowBlock[r - 1] + _bendHeight);
    }

    var leaves = 0;
    double place(_TreeNode n) {
      final r = rows - 1 - level[n]!;
      double x;
      if (n.children.isEmpty) {
        x = _pad + _columnWidth * (leaves++ + 0.5);
      } else {
        final xs = [for (final c in n.children) place(c)];
        x = (xs.first + xs.last) / 2;
      }
      n.center = Offset(x, rowTop[r] + n.size / 2);
      return x;
    }

    place(goal);
    final contentWidth = leaves * _columnWidth + _pad * 2;
    // More room at the bottom, so the roots can be moved clear of the
    // buttons in the corner.
    const bottomPad = _pad + 72;
    final contentHeight = rowTop.last + rowBlock.last + bottomPad;
    final width = math.max(view.width, contentWidth);
    final height = math.max(view.height, contentHeight);
    final shift = Offset((width - contentWidth) / 2,
        math.max(0.0, (height - contentHeight) / 2));
    for (final n in nodes) {
      n.center += shift;
    }

    final edges = <_Edge>[];
    for (final n in nodes) {
      final r = rows - 1 - level[n]!;
      // The bottom of the bend band under this node's row.
      final bandEnd = (r + 1 < rows ? rowTop[r + 1] : 0) + shift.dy;
      for (final c in n.children) {
        final a = c.top;
        final b = n.underLabel;
        final path = Path()..moveTo(a.dx, a.dy);
        if (a.dx == b.dx) {
          path.lineTo(b.dx, b.dy);
        } else {
          final mid = (bandEnd + b.dy) / 2;
          path
            ..lineTo(a.dx, bandEnd)
            ..cubicTo(a.dx, mid, b.dx, mid, b.dx, b.dy);
        }
        edges.add(_Edge(c, n, path));
      }
    }
    return (nodes, edges, Size(width, height));
  }

  /// Puts [focus] across the middle and low in a [view]-sized viewport, so
  /// what it joins into, above it, is in view too.
  void _focusOn(Offset focus, Size view, Size canvas) {
    final dx =
        (view.width / 2 - focus.dx).clamp(view.width - canvas.width, 0.0);
    final dy =
        (view.height * 0.7 - focus.dy).clamp(view.height - canvas.height, 0.0);
    _transform.value = Matrix4.translationValues(dx, dy, 0);
  }

  /// The smallest scale the tree opens at whole; a bigger tree opens on
  /// where the user is instead.
  static const _readableScale = 0.6;

  /// How the tree opens: whole when it fits at a readable size, otherwise
  /// on the step being worked on.
  void _open(List<_TreeNode> nodes, Size view, Size canvas) {
    if (_fitScale(view, canvas) >= _readableScale) {
      _showAll(view, canvas);
    } else {
      _focusOn(_focusNode(nodes).center, view, canvas);
    }
  }

  /// The scale at which the whole [canvas] fits in [view] (at most 1).
  static double _fitScale(Size view, Size canvas) => math.min(
      1.0, math.min(view.width / canvas.width, view.height / canvas.height));

  /// Zooms out until the whole tree fits, centred.
  void _showAll(Size view, Size canvas) {
    final s = _fitScale(view, canvas);
    _transform.value = Matrix4.translationValues(
        (view.width - canvas.width * s) / 2,
        (view.height - canvas.height * s) / 2,
        0)
      ..multiply(Matrix4.diagonal3Values(s, s, 1));
  }

  /// The step being worked on lowest in the tree; the goal when none is.
  _TreeNode _focusNode(List<_TreeNode> nodes) =>
      nodes
          .where(
              (n) => n.kind == _NodeKind.step && n.state == _NodeState.current)
          .fold<_TreeNode?>(
              null,
              (low, n) =>
                  low == null || n.center.dy > low.center.dy ? n : low) ??
      nodes.first;

  String _stateLabel(_NodeState s) {
    final l = context.l10n;
    return switch (s) {
      _NodeState.reached => l.goalTreeReached,
      _NodeState.current => l.goalTreeHere,
      _NodeState.ahead => l.goalTreeAhead,
      _NodeState.locked => l.goalTreeLocked,
    };
  }

  void _openNode(_TreeNode node) {
    final l = context.l10n;
    final theme = Theme.of(context);
    final goalColor = Color(_objective.color);
    final m = node.metric;
    showAppSheet<void>(
      context,
      builder: (ctx) => AppSheet(
        title: node.title,
        children: [
          Text(_stateLabel(node.state),
              style: theme.textTheme.labelLarge?.copyWith(
                  color: node.state == _NodeState.reached
                      ? goalColor
                      : theme.colorScheme.onSurfaceVariant)),
          const SizedBox(height: AppSpace.md),
          if (m != null) ...[
            Text(l.goalTreeIndicator(m.name),
                style: theme.textTheme.bodyMedium),
            const SizedBox(height: AppSpace.sm),
            ClipRRect(
              borderRadius: BorderRadius.circular(AppRadius.pill),
              child: LinearProgressIndicator(
                value: (m.current / node.at).clamp(0.0, 1.0),
                minHeight: 8,
                color: goalColor,
                backgroundColor:
                    theme.colorScheme.onSurface.withValues(alpha: 0.12),
              ),
            ),
            const SizedBox(height: AppSpace.sm),
            Text(
              l.goalTreeProgress(formatDecimal(math.min(m.current, node.at)),
                  formatDecimal(node.at), m.unit),
              style: theme.textTheme.bodyMedium,
            ),
            if (node.state != _NodeState.reached) ...[
              const SizedBox(height: AppSpace.xs),
              Text(
                l.goalTreeLeft(formatDecimal(node.at - m.current), m.unit),
                style: theme.textTheme.bodyMedium
                    ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
              ),
            ],
          ] else ...[
            Text(
              l.goalTreeGoalProgress(node.percent),
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: AppSpace.sm),
            // What meets here, each with how far it is.
            for (final c in node.children)
              Padding(
                padding: const EdgeInsets.only(bottom: AppSpace.xs),
                child: Row(
                  children: [
                    Icon(
                      c.state == _NodeState.reached
                          ? Icons.check_circle
                          : c.state == _NodeState.locked
                              ? Icons.lock_outline
                              : Icons.radio_button_unchecked,
                      size: 18,
                      color: c.state == _NodeState.reached
                          ? goalColor
                          : theme.colorScheme.onSurfaceVariant,
                    ),
                    const SizedBox(width: AppSpace.sm),
                    Expanded(
                      child: Text(c.metric?.name ?? c.title,
                          style: theme.textTheme.bodyMedium),
                    ),
                  ],
                ),
              ),
            if (node.kind == _NodeKind.goal &&
                _objective.description.trim().isNotEmpty) ...[
              const SizedBox(height: AppSpace.sm),
              Text(_objective.description,
                  style: theme.textTheme.bodyMedium
                      ?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
            ],
          ],
          // The draft is the AI's guess: the user fixes it by tapping.
          if (_canFix(node)) ...[
            const SizedBox(height: AppSpace.lg),
            Text(l.goalTreeFixHint, style: theme.textTheme.labelLarge),
            const SizedBox(height: AppSpace.sm),
            Wrap(
              spacing: AppSpace.sm,
              runSpacing: AppSpace.sm,
              children: [
                OutlinedButton.icon(
                  icon: const Icon(Icons.check),
                  label: Text(l.goalTreeAlreadyDone),
                  onPressed: () {
                    Navigator.of(ctx).pop();
                    _markDone(node.metrics.toList());
                  },
                ),
                if (node.kind == _NodeKind.step) ...[
                  OutlinedButton.icon(
                    icon: const Icon(Icons.call_split),
                    label: Text(l.goalTreeTooVague),
                    onPressed: () {
                      Navigator.of(ctx).pop();
                      _redo(node, otherWay: false);
                    },
                  ),
                  OutlinedButton.icon(
                    icon: const Icon(Icons.swap_horiz),
                    label: Text(l.goalTreeNotForMe),
                    onPressed: () {
                      Navigator.of(ctx).pop();
                      _redo(node, otherWay: true);
                    },
                  ),
                ],
              ],
            ),
          ],
        ],
      ),
    );
  }

  /// Whether [node] can be fixed by hand: a join, or the end of a root (the
  /// part itself, not a milestone on the way), not reached yet.
  bool _canFix(_TreeNode node) {
    if (_generating || node.state == _NodeState.reached) return false;
    if (node.kind == _NodeKind.join) return true;
    final m = node.metric;
    return node.kind == _NodeKind.step &&
        m != null &&
        m.id != null &&
        node.at >= m.target;
  }

  /// "Already done": every indicator in [metrics] is set to its target.
  Future<void> _markDone(List<Metric> metrics) async {
    final l = context.l10n;
    final messenger = ScaffoldMessenger.of(context);
    final dao = widget.objectiveDao ?? Repository.instance.objective;
    for (final m in metrics) {
      if (m.id != null && m.current < m.target) {
        await dao.setIndicatorCurrent(m.id!, m.target);
      }
    }
    if (!mounted) return;
    setState(() => _objective = _objective.copyWith(metrics: [
          for (final m in _objective.metrics)
            metrics.any((d) => d.id == m.id) && m.current < m.target
                ? m.copyWith(current: m.target)
                : m
        ]));
    messenger.showSnackBar(SnackBar(content: Text(l.goalTreeUpdated)));
  }

  /// "Regenerate path": once the user confirms, the AI breaks the whole
  /// goal down again and its parts replace every indicator of the goal
  /// (their logged progress goes with them). The goal stops being
  /// step-by-step: the breakdown has no order.
  Future<void> _rebuild() async {
    final l = context.l10n;
    final locale = Localizations.localeOf(context);
    final messenger = ScaffoldMessenger.of(context);
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l.goalTreeRebuildTitle),
        content: Text(l.goalTreeRebuildBody),
        actions: [
          TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: Text(l.cancel)),
          FilledButton(
              onPressed: () => Navigator.of(ctx).pop(true),
              child: Text(l.goalTreeRegenerate)),
        ],
      ),
    );
    if (ok != true || !mounted) return;
    final ai = widget.aiService ?? AiService();
    final dao = widget.objectiveDao ?? Repository.instance.objective;
    setState(() => _generating = true);
    Object? failure;
    try {
      final cfg = await (widget.userConfigDao ?? Repository.instance.userConfig)
          .getConfig();
      final made =
          await ai.rebuildGoal(objective: _objective, cfg: cfg, locale: locale);
      await dao.updateObjectiveWithIndicators(
          _objective.copyWith(sequential: false), [
        for (final n in made) (metric: n, setCurrent: true, setPractice: false),
      ]);
      final fresh = (await dao.getObjectives())
          .where((o) => o.id == _objective.id)
          .firstOrNull;
      if (mounted && fresh != null) {
        setState(() {
          _objective = fresh;
          _laidOutFor = null;
        });
      }
    } catch (e) {
      failure = e;
    }
    if (!mounted) return;
    setState(() => _generating = false);
    messenger.showSnackBar(SnackBar(
        content: Text(failure != null
            ? AiService.describeError(failure, l)
            : l.goalTreeUpdated)));
  }

  /// "Too vague" (split the part) or "Not for me" ([otherWay]: another way
  /// to get it done): the AI remakes the part, and its indicator is
  /// replaced by the new ones, which hang where it was.
  Future<void> _redo(_TreeNode node, {required bool otherWay}) async {
    final m = node.metric!;
    final l = context.l10n;
    final locale = Localizations.localeOf(context);
    final messenger = ScaffoldMessenger.of(context);
    final ai = widget.aiService ?? AiService();
    final dao = widget.objectiveDao ?? Repository.instance.objective;
    setState(() => _generating = true);
    Object? failure;
    try {
      final cfg = await (widget.userConfigDao ?? Repository.instance.userConfig)
          .getConfig();
      final made = await ai.redoPart(
        objective: _objective,
        metric: m,
        title: node.title,
        otherWay: otherWay,
        cfg: cfg,
        locale: locale,
      );
      await dao.updateObjectiveWithIndicators(_objective, [
        for (final k in _objective.metrics)
          if (k.id != m.id) (metric: k, setCurrent: false, setPractice: false),
        for (final n in made) (metric: n, setCurrent: true, setPractice: false),
      ]);
      final fresh = (await dao.getObjectives())
          .where((o) => o.id == _objective.id)
          .firstOrNull;
      if (mounted && fresh != null) {
        setState(() {
          _objective = fresh;
          _laidOutFor = null;
        });
      }
    } catch (e) {
      failure = e;
    }
    if (!mounted) return;
    setState(() => _generating = false);
    messenger.showSnackBar(SnackBar(
        content: Text(failure != null
            ? AiService.describeError(failure, l)
            : l.goalTreeUpdated)));
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final theme = Theme.of(context);
    final o = _objective;
    final textScaler = MediaQuery.textScalerOf(context);
    final direction = Directionality.of(context);
    double labelHeight(_TreeNode n) =>
        _NodeView.lines(n, theme, Color(o.color)).fold(0.0, (h, line) {
          final (text, style, maxLines) = line;
          final painter = TextPainter(
            text: TextSpan(text: text, style: style),
            textAlign: TextAlign.center,
            textDirection: direction,
            textScaler: textScaler,
            maxLines: maxLines,
            ellipsis: '…',
          )..layout(maxWidth: _labelWidth - 2 * AppSpace.xs);
          final height = painter.height;
          painter.dispose();
          return h + height;
        });

    final tree = LayoutBuilder(builder: (context, box) {
      final view = box.biggest;
      final (nodes, edges, canvas) = _layout(o, view, labelHeight);
      if (_laidOutFor != view) {
        _laidOutFor = view;
        _open(nodes, view, canvas);
      }
      return Stack(
        children: [
          InteractiveViewer(
            transformationController: _transform,
            onInteractionStart: (_) {
              if (!_moved) setState(() => _moved = true);
            },
            constrained: false,
            // However big the tree, it can always be zoomed out until it
            // fits, with room to spare.
            minScale: math.min(0.4, _fitScale(view, canvas) * 0.8),
            maxScale: 2.5,
            // Zoomed out, the tree is smaller than the screen: the margin
            // lets it sit anywhere in it instead of sticking to a corner.
            boundaryMargin: EdgeInsets.symmetric(
                horizontal: view.width, vertical: view.height),
            child: SizedBox.fromSize(
              size: canvas,
              child: Stack(
                children: [
                  Positioned.fill(
                    child: CustomPaint(
                      painter: _EdgePainter(
                        edges: edges,
                        reached: Color(o.color),
                        ahead: theme.colorScheme.outlineVariant,
                      ),
                    ),
                  ),
                  for (final n in nodes)
                    Positioned(
                      left: n.center.dx - _labelWidth / 2,
                      top: n.center.dy - n.size / 2,
                      width: _labelWidth,
                      child: _NodeView(
                        node: n,
                        size: n.size,
                        goalColor: Color(o.color),
                        stateLabel: _stateLabel(n.state),
                        onTap: () => _openNode(n),
                      ),
                    ),
                ],
              ),
            ),
          ),
          // The hint goes once the user has moved the tree: by then they
          // know, and it would only cover the roots.
          if (!_moved)
            Positioned(
              left: AppSpace.lg,
              right: AppSpace.lg + 56,
              bottom: AppSpace.lg,
              // On a background, so the tree never shows through the hint.
              child: Align(
                alignment: AlignmentDirectional.centerStart,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surfaceContainerHigh,
                    borderRadius: BorderRadius.circular(AppRadius.control),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: AppSpace.sm, vertical: AppSpace.xs),
                    child: Text(
                      l.goalTreeHint,
                      style: theme.textTheme.bodySmall
                          ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                    ),
                  ),
                ),
              ),
            ),
          Positioned(
            right: AppSpace.lg,
            bottom: AppSpace.lg + 56,
            child: FloatingActionButton.small(
              heroTag: null,
              tooltip: l.goalTreeShowAll,
              onPressed: () => _showAll(view, canvas),
              child: const Icon(Icons.zoom_out_map),
            ),
          ),
          Positioned(
            right: AppSpace.lg,
            bottom: AppSpace.lg,
            child: FloatingActionButton.small(
              heroTag: null,
              tooltip: l.goalTreeRecenter,
              onPressed: () => _focusOn(_focusNode(nodes).center, view, canvas),
              child: const Icon(Icons.my_location),
            ),
          ),
        ],
      );
    });
    final missing = _withoutPath.isNotEmpty || _withoutJoins;
    return Scaffold(
      appBar: AppBar(
        title: Text(l.goalTreeTitle),
        actions: [
          // Once nothing is missing, the path can still be made again.
          if (!missing && o.metrics.isNotEmpty)
            IconButton(
              tooltip: l.goalTreeRegenerate,
              onPressed: _generating ? null : _rebuild,
              icon: _generating
                  ? const SizedBox.square(
                      dimension: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.auto_awesome),
            ),
        ],
      ),
      // The offer to generate the path sits above the tree, never over it.
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // A part being remade ("Too vague", "Not for me").
          if (_generating && !missing) const LinearProgressIndicator(),
          if (missing)
            Material(
              color: theme.colorScheme.surfaceContainerHigh,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                    AppSpace.lg, AppSpace.md, AppSpace.lg, AppSpace.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                        _withoutPath.isNotEmpty
                            ? l.goalTreeNoPath
                            : l.goalTreeNoJoins,
                        style: theme.textTheme.bodyMedium),
                    const SizedBox(height: AppSpace.sm),
                    FilledButton.tonalIcon(
                      onPressed: _generating ? null : _generatePath,
                      icon: _generating
                          ? const SizedBox.square(
                              dimension: 18,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Icon(Icons.auto_awesome),
                      label: Text(l.goalTreeGenerate),
                    ),
                  ],
                ),
              ),
            ),
          Expanded(child: tree),
        ],
      ),
    );
  }
}

/// One node: a round button and its title underneath (with the indicator's
/// name on the top step of a root, and its count on the step being worked
/// on).
class _NodeView extends StatelessWidget {
  final _TreeNode node;
  final double size;
  final Color goalColor;
  final String stateLabel;
  final VoidCallback? onTap;

  const _NodeView({
    required this.node,
    required this.size,
    required this.goalColor,
    required this.stateLabel,
    required this.onTap,
  });

  static String? _progressLine(_TreeNode node) {
    final m = node.metric;
    if (node.state != _NodeState.current || m == null) return null;
    return '${formatDecimal(math.min(m.current, node.at))} / '
        '${formatDecimal(node.at)} ${m.unit}';
  }

  /// The lines under the node: text, style and most lines. [_layout]
  /// measures these same lines, so the roots end right under them.
  static List<(String, TextStyle?, int)> lines(
      _TreeNode node, ThemeData theme, Color goalColor) {
    final cs = theme.colorScheme;
    final dim =
        node.state == _NodeState.ahead || node.state == _NodeState.locked;
    final progress = _progressLine(node);
    return [
      if (node.caption != null)
        (
          node.caption!,
          theme.textTheme.labelSmall?.copyWith(
              color: cs.onSurfaceVariant, fontWeight: FontWeight.w700),
          // Two lines: cut to one, a name can't be read at any zoom.
          2,
        ),
      (
        node.title,
        switch (node.kind) {
          _NodeKind.goal => theme.textTheme.titleMedium
              ?.copyWith(color: cs.onSurface, fontWeight: FontWeight.w600),
          _NodeKind.join => theme.textTheme.titleSmall?.copyWith(
              color: dim ? cs.onSurfaceVariant : cs.onSurface,
              fontWeight: FontWeight.w600),
          _NodeKind.step => theme.textTheme.bodySmall?.copyWith(
              color: dim ? cs.onSurfaceVariant : cs.onSurface,
              fontWeight:
                  node.state == _NodeState.current ? FontWeight.w600 : null,
            ),
        },
        // Four lines: milestones often differ only at the end ("... with
        // 50%" / "... with 70%"), which three lines cut off.
        4,
      ),
      if (progress != null)
        (
          progress,
          theme.textTheme.labelSmall
              ?.copyWith(color: goalColor, fontWeight: FontWeight.w600),
          2,
        ),
      if (node.status != null)
        (
          node.status!,
          theme.textTheme.labelSmall?.copyWith(
              color: node.behind ? cs.error : cs.onSurfaceVariant,
              fontWeight: node.behind ? FontWeight.w700 : null),
          2,
        ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final onGoal =
        ThemeData.estimateBrightnessForColor(goalColor) == Brightness.dark
            ? Colors.white
            : Colors.black;
    final reached = node.state == _NodeState.reached;
    final current = node.state == _NodeState.current;
    final meets = node.kind != _NodeKind.step; // a join or the goal
    final tint =
        Color.alphaBlend(goalColor.withValues(alpha: 0.14), cs.surface);

    final (Color fill, Color border, Color ink) = switch (node.state) {
      _NodeState.reached => (goalColor, goalColor, onGoal),
      _NodeState.locked => (
          cs.surfaceContainerHighest,
          cs.outlineVariant,
          cs.onSurfaceVariant
        ),
      _ when meets => (tint, goalColor, goalColor),
      _NodeState.current => (cs.surface, goalColor, goalColor),
      _ => (cs.surfaceContainerHighest, cs.outlineVariant, cs.onSurfaceVariant),
    };
    final isGoal = node.kind == _NodeKind.goal;
    final Widget inside = switch (node.kind) {
      _ when meets && reached => Icon(isGoal ? Icons.emoji_events : Icons.check,
          color: ink, size: isGoal ? 40 : 30),
      _ when meets && node.state == _NodeState.locked =>
        Icon(Icons.lock_outline, color: ink, size: 24),
      _ when meets => Stack(
          alignment: Alignment.center,
          children: [
            // How far it is, as a ring round the percentage.
            SizedBox.square(
              dimension: size - 14,
              child: CircularProgressIndicator(
                value: node.percent / 100,
                strokeWidth: isGoal ? 5 : 4,
                strokeCap: StrokeCap.round,
                color: goalColor,
                backgroundColor: goalColor.withValues(alpha: 0.18),
              ),
            ),
            Text('${node.percent}%',
                style: (isGoal
                        ? theme.textTheme.titleMedium
                        : theme.textTheme.labelLarge)
                    ?.copyWith(color: goalColor, fontWeight: FontWeight.w700)),
          ],
        ),
      _ => switch (node.state) {
          _NodeState.reached => Icon(Icons.check, color: ink),
          _NodeState.locked => Icon(Icons.lock_outline, color: ink, size: 20),
          _NodeState.current => Text('${(node.progress * 100).round()}%',
              style: theme.textTheme.labelMedium
                  ?.copyWith(color: ink, fontWeight: FontWeight.w700)),
          _NodeState.ahead => Icon(Icons.circle, color: ink, size: 10),
        },
    };
    final progressLine = _progressLine(node);

    return Semantics(
      button: onTap != null,
      label: [
        if (node.caption != null) node.caption!,
        node.title,
        stateLabel,
        if (meets && !reached) '${node.percent}%',
        if (progressLine != null) progressLine,
        if (node.status != null) node.status!,
      ].join(', '),
      excludeSemantics: true,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Material(
            color: fill,
            shape: CircleBorder(
                side:
                    BorderSide(color: border, width: current || meets ? 3 : 2)),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: onTap,
              child: SizedBox.square(
                  dimension: size, child: Center(child: inside)),
            ),
          ),
          const SizedBox(height: AppSpace.xs),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpace.xs),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (final (text, style, maxLines)
                    in lines(node, theme, goalColor))
                  Text(
                    text,
                    textAlign: TextAlign.center,
                    maxLines: maxLines,
                    overflow: TextOverflow.ellipsis,
                    style: style,
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// The roots: each edge's path, in the goal's colour as far as the
/// indicator has got, grey beyond.
class _EdgePainter extends CustomPainter {
  final List<_Edge> edges;
  final Color reached;
  final Color ahead;

  _EdgePainter(
      {required this.edges, required this.reached, required this.ahead});

  @override
  void paint(Canvas canvas, Size size) {
    final done = Paint()
      ..color = reached
      ..strokeWidth = 4
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    final todo = Paint()
      ..color = ahead
      ..strokeWidth = 2.5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    for (final e in edges) {
      // Along a root: as far as its indicator has got towards the step
      // above. Into a join or the goal: lit once what joins is reached.
      final share = e.to.kind == _NodeKind.step
          ? e.to.progress
          : (e.from.state == _NodeState.reached ? 1.0 : 0.0);
      canvas.drawPath(e.path, todo);
      if (share <= 0) continue;
      for (final PathMetric metric in e.path.computeMetrics()) {
        canvas.drawPath(metric.extractPath(0, metric.length * share), done);
      }
    }
  }

  @override
  bool shouldRepaint(_EdgePainter old) =>
      old.edges != edges || old.reached != reached || old.ahead != ahead;
}
