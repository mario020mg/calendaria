import 'dart:async';
import 'package:ai_calendar/services/calendar_engine/ai_context_builder.dart';
import 'package:ai_calendar/services/calendar_engine/time_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import '../db/database.dart';
import '../models/models.dart';

import '../services/ai_service.dart';
import '../widgets/activation_chips.dart';

// ═══════════════════════════════════════════════════════════════════════════════
// TODAY SCREEN
// ═══════════════════════════════════════════════════════════════════════════════

class TodayScreen extends StatefulWidget {
  const TodayScreen({super.key});
  @override
  State<TodayScreen> createState() => _TodayScreenState();
}

class _TodayScreenState extends State<TodayScreen> {
  // ── State ──────────────────────────────────────────────────────────────────
  DayPlan? _plan;
  bool _loading = true;
  bool _generating = false;
  bool _reasoningExpanded = false;
  bool _warningsDismissed = false;
  WeekTemplate? _activeTemplate;
  String? _originalPrompt;
  Set<int> _doneBlocks = {}; // indices of completed blocks

  // ── Services & controllers ─────────────────────────────────────────────────
  final _aiService = AiService();
  final _promptCtrl = TextEditingController();
  final _adjustCtrl = TextEditingController();

  // ── Clock ticker ───────────────────────────────────────────────────────────
  late Timer _clockTimer;
  DateTime _now = DateTime.now();

  // ── Scroll ─────────────────────────────────────────────────────────────────
  final _scrollCtrl = ScrollController();

  @override
  void initState() {
    super.initState();
    _load();
    // Tick every 30 seconds to keep "now" metric and date fresh.
    _clockTimer = Timer.periodic(const Duration(seconds: 30), (_) {
      if (mounted) setState(() => _now = DateTime.now());
    });
  }

  @override
  void dispose() {
    _clockTimer.cancel();
    _promptCtrl.dispose();
    _adjustCtrl.dispose();
    _scrollCtrl.dispose();
    super.dispose();
  }

  // ── Data loading ───────────────────────────────────────────────────────────

  Future<void> _load() async {
    final plan = await AppDatabase.instance.getPlanForDate(_now);
    if (mounted) {
      setState(() {
        _plan = plan;
        _loading = false;
        _doneBlocks = {};
      });
    }
  }

  // ── Generate ───────────────────────────────────────────────────────────────

  Future<void> _showGenerateSheet() async {
    final cfg = await AppDatabase.instance.getConfig(); // load cfg first
    final usableMin = TimeUtils.usableMinutes(cfg);
    ActivationLevel selected = ActivationLevel.normal;
    final templates = await AppDatabase.instance.getTemplates();
    final todayDow = _now.weekday - 1;
    WeekTemplate? template = templates.isNotEmpty
        ? templates.firstWhere(
            (t) => t.blocksForDay(todayDow).isNotEmpty,
            orElse: () => templates.first,
          )
        : null;

    if (!mounted) return;
    await showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        backgroundColor: const Color(0xFF13131A),
        shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
        builder: (ctx) => StatefulBuilder(
              builder: (ctx, setSheet) => Padding(
                padding: EdgeInsets.fromLTRB(
                    20, 16, 20, MediaQuery.of(ctx).viewInsets.bottom + 36),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Container(
                          width: 36,
                          height: 4,
                          decoration: BoxDecoration(
                            color: const Color(0xFF2E2E40),
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      Row(children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: const Color(0xFF7C6AF7).withAlpha(30),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Icon(Icons.auto_awesome,
                              color: Color(0xFF7C6AF7), size: 18),
                        ),
                        const SizedBox(width: 12),
                        const Text('Generar plan de hoy',
                            style: TextStyle(
                                fontSize: 17, fontWeight: FontWeight.w700)),
                      ]),
                      const SizedBox(height: 24),
                      _sheetLabel('Nivel de activación'),
                      const SizedBox(height: 8),
                      ActivationChips(
                        selected: selected,
                        onChanged: (l) => setSheet(() => selected = l),
                        usableMinutes: usableMin,
                      ),
                      if (templates.isNotEmpty) ...[
                        const SizedBox(height: 20),
                        _sheetLabel('Semana tipo'),
                        const SizedBox(height: 8),
                        DropdownButtonFormField<WeekTemplate?>(
                          value: template,
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: const Color(0xFF1E1E2A),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide.none,
                            ),
                            contentPadding: const EdgeInsets.symmetric(
                                horizontal: 14, vertical: 12),
                          ),
                          items: [
                            const DropdownMenuItem(
                                value: null, child: Text('Sin semana tipo')),
                            ...templates.map((t) => DropdownMenuItem(
                                value: t, child: Text(t.name))),
                          ],
                          onChanged: (t) => setSheet(() => template = t),
                        ),
                      ],
                      const SizedBox(height: 20),
                      _sheetLabel('Restricciones de hoy (opcional)'),
                      const SizedBox(height: 8),
                      TextField(
                        controller: _promptCtrl,
                        maxLines: 2,
                        style: const TextStyle(fontSize: 14),
                        decoration: InputDecoration(
                          hintText: 'Ej: Sin reuniones antes de las 10…',
                          hintStyle: const TextStyle(color: Color(0xFF4A4A60)),
                          filled: true,
                          fillColor: const Color(0xFF1E1E2A),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ),
                          contentPadding: const EdgeInsets.all(14),
                        ),
                      ),
                      const SizedBox(height: 20),
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: FilledButton(
                          style: FilledButton.styleFrom(
                            backgroundColor: const Color(0xFF7C6AF7),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14)),
                          ),
                          onPressed: () {
                            Navigator.pop(ctx);
                            _generate(selected, template);
                          },
                          child: const Text('✨ Generar plan',
                              style: TextStyle(fontSize: 15)),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ));
  }

  Future<void> _generate(ActivationLevel level, WeekTemplate? template) async {
    setState(() {
      _generating = true;
      _warningsDismissed = false;
    });
    try {
      final cfg = await AppDatabase.instance.getConfig();
      final events = await AppDatabase.instance.getEvents();
      final objectives = await AppDatabase.instance.getObjectives();
      final recentPlans = await AppDatabase.instance.getRecentPlans(limit: 7);
      final savedPrompt = _promptCtrl.text.trim();

      final ctx = AiContextBuilder.buildContext(
        date: _now,
        activation: level,
        cfg: cfg,
        events: events,
        objectives: objectives,
        template: template,
        userPrompt: savedPrompt,
        recentPlans: recentPlans,
      );

      var plan = await _aiService.generatePlan(ctx: ctx, cfg: cfg);
      plan = await AppDatabase.instance.savePlan(plan);

      if (mounted) {
        setState(() {
          _plan = plan;
          _activeTemplate = template;
          _originalPrompt = savedPrompt;
          _generating = false;
          _doneBlocks = {};
          _reasoningExpanded = false;
        });
        _promptCtrl.clear();
        _scrollToNow();
      }
    } catch (e) {
      if (mounted) {
        setState(() => _generating = false);
        _showError(e.toString());
      }
    }
  }

  // ── Adjust ─────────────────────────────────────────────────────────────────

  Future<void> _adjust() async {
    if (_plan == null || _adjustCtrl.text.trim().isEmpty) return;
    setState(() => _generating = true);
    try {
      final cfg = await AppDatabase.instance.getConfig();
      final events = await AppDatabase.instance.getEvents();
      final objectives = await AppDatabase.instance.getObjectives();
      final recentPlans = await AppDatabase.instance.getRecentPlans(limit: 7);

      final ctx = AiContextBuilder.buildContext(
        date: _plan!.targetDate,
        activation: _plan!.activationLevel,
        cfg: cfg,
        events: events,
        objectives: objectives,
        template: _activeTemplate,
        userPrompt: _originalPrompt,
        recentPlans: recentPlans,
      );

      var plan = await _aiService.adjustPlan(
        plan: _plan!,
        userRequest: _adjustCtrl.text.trim(),
        ctx: ctx,
        cfg: cfg,
      );
      plan = await AppDatabase.instance.savePlan(plan);

      if (mounted) {
        setState(() {
          _plan = plan;
          _generating = false;
          _doneBlocks = {};
        });
        _adjustCtrl.clear();
      }
    } catch (e) {
      if (mounted) {
        setState(() => _generating = false);
        _showError(e.toString());
      }
    }
  }

  // ── Helpers ────────────────────────────────────────────────────────────────

  void _showError(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(msg),
      backgroundColor: const Color(0xFFE53E3E),
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    ));
  }

  Future<void> _confirmStartOver() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF1A1A26),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('¿Empezar de cero?'),
        content: const Text('Se reemplazará el plan actual.',
            style: TextStyle(color: Color(0xFF9090A8))),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFF7C6AF7)),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Confirmar'),
          ),
        ],
      ),
    );
    if (confirm == true) _showGenerateSheet();
  }

  void _scrollToNow() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollCtrl.hasClients) {
        _scrollCtrl.animateTo(
          _nowScrollOffset(),
          duration: const Duration(milliseconds: 600),
          curve: Curves.easeOutCubic,
        );
      }
    });
  }

  double _nowScrollOffset() {
    if (_plan == null || _plan!.blocks.isEmpty) return 0;
    final first = _plan!.blocks.first;
    final firstMin = first.start.hour * 60 + first.start.minute;
    final nowMin = _now.hour * 60 + _now.minute;
    final elapsed = (nowMin - firstMin).clamp(0, 9999);
    return elapsed * _kMinuteHeight;
  }

  Widget _sheetLabel(String text) => Text(text,
      style: const TextStyle(fontSize: 12, color: Color(0xFF6060A0)));

  // ── Progress summary ───────────────────────────────────────────────────────

  (int done, int total, int remainingMin) _progressSummary() {
    if (_plan == null) return (0, 0, 0);
    final blocks = _plan!.blocks.where((b) => !b.isFree).toList();
    final total = blocks.length;
    final done = _doneBlocks.length;
    final nowMin = _now.hour * 60 + _now.minute;
    final remaining = blocks
        .where((b) => !_doneBlocks.contains(_plan!.blocks.indexOf(b)))
        .where((b) => b.end.hour * 60 + b.end.minute > nowMin)
        .fold(0, (sum, b) => sum + b.durationMinutes);
    return (done, total, remaining);
  }

  // ── Build ──────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0E0E16),
      appBar: _buildAppBar(),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _plan == null
              ? _buildEmptyState()
              : _buildPlanView(),
      floatingActionButton: _plan != null ? _buildFAB() : null,
    );
  }

  AppBar _buildAppBar() {
    return AppBar(
      backgroundColor: const Color(0xFF0E0E16),
      elevation: 0,
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            DateFormat('EEEE', 'es').format(_now),
            style: const TextStyle(
                fontSize: 22, fontWeight: FontWeight.w800, letterSpacing: -0.5),
          ),
          Text(
            DateFormat('d MMMM y', 'es').format(_now),
            style: const TextStyle(fontSize: 12, color: Color(0xFF6060A0)),
          ),
        ],
      ),
      actions: [
        if (_plan != null) _buildActivationBadge(),
        const SizedBox(width: 4),
        IconButton(
          onPressed: _generating ? null : _showGenerateSheet,
          icon: _generating
              ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                      strokeWidth: 2, color: Color(0xFF7C6AF7)))
              : const Icon(Icons.auto_awesome, color: Color(0xFF7C6AF7)),
          tooltip: 'Generar plan',
        ),
        const SizedBox(width: 4),
      ],
    );
  }

  Widget _buildActivationBadge() {
    final level = _plan!.activationLevel;
    return GestureDetector(
      onTap: _generating ? null : _showGenerateSheet,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: const Color(0xFF7C6AF7).withAlpha(25),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
              color: const Color(0xFF7C6AF7).withAlpha(60), width: 1),
        ),
        child: Text(level.label,
            style: const TextStyle(
                fontSize: 11,
                color: Color(0xFFA78BFA),
                fontWeight: FontWeight.w600)),
      ),
    );
  }

  // ── Empty state ────────────────────────────────────────────────────────────

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: const Color(0xFF7C6AF7).withAlpha(20),
                shape: BoxShape.circle,
              ),
              child: const Center(
                child: Text('📅', style: TextStyle(fontSize: 36)),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              DateFormat('HH:mm').format(_now),
              style: const TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.w800,
                color: Color(0xFF2E2E50),
                letterSpacing: -2,
              ),
            ),
            const SizedBox(height: 8),
            const Text('Sin plan para hoy',
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF9090A8))),
            const SizedBox(height: 8),
            const Text('Genera un plan personalizado\npara empezar el día.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, color: Color(0xFF5A5A72))),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: FilledButton.icon(
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFF7C6AF7),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)),
                ),
                onPressed: _showGenerateSheet,
                icon: const Icon(Icons.auto_awesome),
                label: const Text('Generar mi plan de hoy',
                    style: TextStyle(fontSize: 15)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Plan view ──────────────────────────────────────────────────────────────

  Widget _buildPlanView() {
    return Column(
      children: [
        _buildProgressHeader(),
        if (_plan!.warnings.isNotEmpty && !_warningsDismissed)
          _buildWarningsBanner(),
        Expanded(
          child: ListView(
            controller: _scrollCtrl,
            padding: const EdgeInsets.only(bottom: 120),
            children: [
              _buildTimeline(),
              _buildReasoningCard(),
            ],
          ),
        ),
      ],
    );
  }

  // ── Progress header ────────────────────────────────────────────────────────

  Widget _buildProgressHeader() {
    final (done, total, remainingMin) = _progressSummary();
    final pct = total == 0 ? 0.0 : done / total;
    final remainingHours = remainingMin ~/ 60;
    final remainingMins = remainingMin % 60;
    final remainingStr = remainingHours > 0
        ? '${remainingHours}h ${remainingMins}min restantes'
        : '${remainingMins}min restantes';

    return Container(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
      decoration: const BoxDecoration(
        color: Color(0xFF0E0E16),
        border: Border(bottom: BorderSide(color: Color(0xFF1E1E2A), width: 1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('$done de $total bloques',
                  style:
                      const TextStyle(fontSize: 12, color: Color(0xFF6060A0))),
              Text(remainingStr,
                  style:
                      const TextStyle(fontSize: 12, color: Color(0xFF6060A0))),
            ],
          ),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: pct,
              minHeight: 4,
              backgroundColor: const Color(0xFF1E1E2A),
              valueColor: const AlwaysStoppedAnimation(Color(0xFF7C6AF7)),
            ),
          ),
        ],
      ),
    );
  }

  // ── Warnings banner ────────────────────────────────────────────────────────

  Widget _buildWarningsBanner() {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      decoration: BoxDecoration(
        color: const Color(0xFFE53E3E).withAlpha(15),
        borderRadius: BorderRadius.circular(12),
        border:
            Border.all(color: const Color(0xFFE53E3E).withAlpha(60), width: 1),
      ),
      child: Column(
        children: [
          ..._plan!.warnings.map((w) => Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                child: Row(children: [
                  const Icon(Icons.warning_amber_rounded,
                      size: 16, color: Color(0xFFFC8181)),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(w,
                        style: const TextStyle(
                            fontSize: 12, color: Color(0xFFFC8181))),
                  ),
                ]),
              )),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: () => setState(() => _warningsDismissed = true),
              child: const Text('Descartar',
                  style: TextStyle(fontSize: 11, color: Color(0xFFFC8181))),
            ),
          ),
        ],
      ),
    );
  }

  // ── Timeline ───────────────────────────────────────────────────────────────

  static const double _kMinuteHeight = 1.4; // px per minute
  static const double _kAxisWidth = 52.0;

  Widget _buildTimeline() {
    if (_plan == null || _plan!.blocks.isEmpty) return const SizedBox();
    final blocks = _plan!.blocks;
    final firstMin = blocks.first.start.hour * 60 + blocks.first.start.minute;
    final lastMin = blocks.last.end.hour * 60 + blocks.last.end.minute;
    final totalMin = lastMin - firstMin;
    final totalHeight = totalMin * _kMinuteHeight;

    final nowMin = _now.hour * 60 + _now.minute;
    final nowOffset =
        ((nowMin - firstMin) * _kMinuteHeight).clamp(0.0, totalHeight);
    final showNow = nowMin >= firstMin && nowMin <= lastMin;

    return Padding(
      padding: const EdgeInsets.fromLTRB(0, 16, 16, 0),
      child: SizedBox(
        height: totalHeight + 40,
        child: Stack(
          children: [
            // ── Hour labels + grid lines ──────────────────────────────
            ..._buildHourGrid(firstMin, lastMin, totalHeight),

            // ── Block tiles ───────────────────────────────────────────
            ...blocks.asMap().entries.map((entry) {
              final idx = entry.key;
              final block = entry.value;
              final blockStart = block.start.hour * 60 + block.start.minute;
              final blockEnd = block.end.hour * 60 + block.end.minute;
              final top = (blockStart - firstMin) * _kMinuteHeight;
              final height = (blockEnd - blockStart) * _kMinuteHeight;

              return Positioned(
                left: _kAxisWidth,
                top: top,
                right: 0,
                height: height.clamp(28.0, double.infinity),
                child: _TimelineBlock(
                  block: block,
                  isDone: _doneBlocks.contains(idx),
                  height: height,
                  onToggleDone: () => setState(() {
                    if (_doneBlocks.contains(idx)) {
                      _doneBlocks.remove(idx);
                    } else {
                      _doneBlocks.add(idx);
                      HapticFeedback.lightImpact();
                    }
                  }),
                  onQuickAdjust: (request) {
                    _adjustCtrl.text = request;
                    _adjust();
                  },
                ),
              );
            }),

            // ── Now metric ─────────────────────────────────────────
            if (showNow)
              Positioned(
                top: nowOffset - 1,
                left: _kAxisWidth - 6,
                right: 0,
                child: const _NowIndicator(),
              ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildHourGrid(int firstMin, int lastMin, double totalHeight) {
    final widgets = <Widget>[];
    final startHour = (firstMin / 60).ceil();
    final endHour = (lastMin / 60).floor();

    for (var h = startHour; h <= endHour; h++) {
      final top = (h * 60 - firstMin) * _kMinuteHeight;
      widgets.add(Positioned(
        top: top - 8,
        left: 0,
        width: _kAxisWidth,
        child: Text(
          '${h.toString().padLeft(2, '0')}:00',
          style: const TextStyle(
              fontSize: 10,
              color: Color(0xFF3A3A55),
              fontWeight: FontWeight.w500),
          textAlign: TextAlign.right,
        ),
      ));
      widgets.add(Positioned(
        top: top,
        left: _kAxisWidth,
        right: 0,
        child: Container(
          height: 1,
          color: const Color(0xFF1A1A26),
        ),
      ));
    }
    return widgets;
  }

  // ── AI Reasoning card ──────────────────────────────────────────────────────

  Widget _buildReasoningCard() {
    if (_plan == null || _plan!.aiReasoning.isEmpty) return const SizedBox();
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF13131E),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: const Color(0xFF1E1E2E), width: 1),
        ),
        child: Column(
          children: [
            InkWell(
              borderRadius: BorderRadius.circular(14),
              onTap: () =>
                  setState(() => _reasoningExpanded = !_reasoningExpanded),
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Row(children: [
                  const Text('💬', style: TextStyle(fontSize: 14)),
                  const SizedBox(width: 8),
                  const Text('Razonamiento IA',
                      style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF6060A0))),
                  const Spacer(),
                  Icon(
                    _reasoningExpanded ? Icons.expand_less : Icons.expand_more,
                    size: 18,
                    color: const Color(0xFF4A4A60),
                  ),
                ]),
              ),
            ),
            if (_reasoningExpanded)
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
                child: Text(
                  _plan!.aiReasoning,
                  style: const TextStyle(
                      fontSize: 13, color: Color(0xFF7070A0), height: 1.6),
                ),
              ),
          ],
        ),
      ),
    );
  }

  // ── FAB (adjust) ───────────────────────────────────────────────────────────

  Widget _buildFAB() {
    return FloatingActionButton.extended(
      backgroundColor: const Color(0xFF7C6AF7),
      onPressed: _generating ? null : _showAdjustSheet,
      icon: _generating
          ? const SizedBox(
              width: 18,
              height: 18,
              child: CircularProgressIndicator(
                  strokeWidth: 2, color: Colors.white))
          : const Icon(Icons.tune_rounded),
      label: Text(_generating ? 'Ajustando…' : 'Ajustar plan'),
    );
  }

  Future<void> _showAdjustSheet() async {
    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF13131A),
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (ctx) => Padding(
        padding: EdgeInsets.fromLTRB(
            20, 16, 20, MediaQuery.of(ctx).viewInsets.bottom + 36),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 36,
                height: 4,
                decoration: BoxDecoration(
                  color: const Color(0xFF2E2E40),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 24),
            Row(children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFF60A5FA).withAlpha(30),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.tune_rounded,
                    color: Color(0xFF60A5FA), size: 18),
              ),
              const SizedBox(width: 12),
              const Text('Ajustar plan',
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
            ]),
            const SizedBox(height: 20),
            TextField(
              controller: _adjustCtrl,
              maxLines: 3,
              autofocus: true,
              style: const TextStyle(fontSize: 14),
              decoration: InputDecoration(
                hintText:
                    'Ej: Mueve el ejercicio a la tarde, añade una siesta…',
                hintStyle: const TextStyle(color: Color(0xFF4A4A60)),
                filled: true,
                fillColor: const Color(0xFF1E1E2A),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.all(14),
              ),
            ),
            const SizedBox(height: 14),
            Row(children: [
              Expanded(
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Color(0xFF2E2E40)),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  onPressed: () => Navigator.pop(ctx),
                  child: const Text('Cancelar'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                flex: 2,
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFF60A5FA),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  onPressed: () {
                    Navigator.pop(ctx);
                    _adjust();
                  },
                  child: const Text('Aplicar ajuste',
                      style: TextStyle(fontSize: 15)),
                ),
              ),
            ]),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: TextButton.icon(
                onPressed: () {
                  Navigator.pop(ctx);
                  _confirmStartOver();
                },
                icon: const Icon(Icons.refresh,
                    size: 16, color: Color(0xFF4A4A60)),
                label: const Text('Empezar de cero',
                    style: TextStyle(color: Color(0xFF4A4A60))),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════════
// TIMELINE BLOCK WIDGET
// ═══════════════════════════════════════════════════════════════════════════════

class _TimelineBlock extends StatelessWidget {
  final DayBlock block;
  final bool isDone;
  final double height;
  final VoidCallback onToggleDone;
  final void Function(String) onQuickAdjust;

  const _TimelineBlock({
    required this.block,
    required this.isDone,
    required this.height,
    required this.onToggleDone,
    required this.onQuickAdjust,
  });

  @override
  Widget build(BuildContext context) {
    final color = block.action.color;
    final isCompact = height < 48;
    final opacity = isDone ? 0.38 : 1.0;

    return Padding(
      padding: const EdgeInsets.only(left: 6, bottom: 2),
      child: Opacity(
        opacity: opacity,
        child: GestureDetector(
          onLongPress: () => _showBlockMenu(context),
          child: Container(
            decoration: BoxDecoration(
              color: block.isFree
                  ? const Color(0xFF13131E)
                  : color.withAlpha(isDone ? 15 : 25),
              borderRadius: BorderRadius.circular(10),
              border: Border(
                left: BorderSide(
                  color: block.isFree
                      ? const Color(0xFF2A2A38)
                      : color.withAlpha(isDone ? 80 : 180),
                  width: 3,
                ),
              ),
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(
                  horizontal: 10, vertical: isCompact ? 4 : 8),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top: 1),
                              child: Text(
                                block.action.icon,
                                style: TextStyle(
                                  fontSize: isCompact ? 11 : 13,
                                ),
                              ),
                            ),
                            const SizedBox(width: 6),
                            Expanded(
                              child: Text(
                                block.description.isNotEmpty
                                    ? block.description
                                    : block.action.label,
                                style: TextStyle(
                                  fontSize: isCompact ? 11 : 13,
                                  fontWeight: FontWeight.w600,
                                  color: isDone
                                      ? const Color(0xFF4A4A60)
                                      : Colors.white,
                                  decoration: isDone
                                      ? TextDecoration.lineThrough
                                      : null,
                                ),
                                softWrap: true,
                                overflow: TextOverflow.visible,
                                maxLines: null,
                              ),
                            ),
                          ],
                        ),
                        if (!isCompact) ...[
                          const SizedBox(height: 4),
                          Text(
                            '${_fmt(block.start)} – ${_fmt(block.end)} · ${block.durationMinutes}min',
                            style: const TextStyle(
                              fontSize: 10,
                              color: Color(0xFF5A5A78),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  // Done toggle
                  if (!block.isFree)
                    GestureDetector(
                      onTap: onToggleDone,
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        width: 22,
                        height: 22,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: isDone
                              ? color.withAlpha(200)
                              : Colors.transparent,
                          border: Border.all(
                            color: isDone ? color : const Color(0xFF3A3A50),
                            width: 1.5,
                          ),
                        ),
                        child: isDone
                            ? const Icon(Icons.check,
                                size: 13, color: Colors.white)
                            : null,
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _showBlockMenu(BuildContext context) {
    HapticFeedback.mediumImpact();
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF13131A),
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
                color: const Color(0xFF2E2E40),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                block.description.isNotEmpty
                    ? block.description
                    : block.action.label,
                style:
                    const TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
              ),
            ),
            const SizedBox(height: 4),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                '${_fmt(block.start)} – ${_fmt(block.end)}',
                style: const TextStyle(fontSize: 12, color: Color(0xFF6060A0)),
              ),
            ),
            const SizedBox(height: 16),
            const Divider(color: Color(0xFF1E1E2A), height: 1),
            _menuItem(ctx, Icons.check_circle_outline, 'Marcar como hecho',
                () => onToggleDone()),
            _menuItem(
                ctx,
                Icons.schedule,
                'Mover a más tarde',
                () =>
                    onQuickAdjust('Mueve "${block.description}" a más tarde')),
            _menuItem(
                ctx,
                Icons.skip_next_outlined,
                'Saltar este bloque',
                () => onQuickAdjust(
                    'Elimina el bloque "${block.description}" y rellena el hueco')),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  Widget _menuItem(
      BuildContext ctx, IconData icon, String label, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, size: 20, color: const Color(0xFF7070A0)),
      title: Text(label, style: const TextStyle(fontSize: 14)),
      onTap: () {
        Navigator.pop(ctx);
        onTap();
      },
    );
  }

  String _fmt(TimeOfDay t) =>
      '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}';
}

// ═══════════════════════════════════════════════════════════════════════════════
// NOW INDICATOR
// ═══════════════════════════════════════════════════════════════════════════════

class _NowIndicator extends StatelessWidget {
  const _NowIndicator();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: const BoxDecoration(
            color: Color(0xFFFC8181),
            shape: BoxShape.circle,
          ),
        ),
        Expanded(
          child: Container(
            height: 2,
            color: const Color(0xFFFC8181),
          ),
        ),
      ],
    );
  }
}
