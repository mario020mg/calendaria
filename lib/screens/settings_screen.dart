import 'package:ai_calendar/services/calendar_engine/calendar_engine.dart';
import 'package:flutter/material.dart';
import '../db/database.dart';
import '../models/models.dart';
import '../services/ai_service.dart';
import '../widgets/activation_chips.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});
  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  UserConfig? _cfg;
  final _keyCtrl = TextEditingController();
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final cfg = await AppDatabase.instance.getConfig();
    final key = await AiService().getApiKey(cfg.aiProvider);
    if (mounted)
      setState(() {
        _cfg = cfg;
        _keyCtrl.text = key ?? '';
      });
  }

  Future<void> _save() async {
    if (_cfg == null) return;
    setState(() => _saving = true);
    await AppDatabase.instance.saveConfig(_cfg!);
    await AiService().saveApiKey(_cfg!.aiProvider, _keyCtrl.text.trim());
    if (mounted) {
      setState(() => _saving = false);
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('✅ Configuración guardada')));
    }
  }

  Future<void> _pickTime(String field) async {
    if (_cfg == null) return;
    final current = switch (field) {
      'usableStart' => _cfg!.usableStart,
      'usableEnd' => _cfg!.usableEnd,
      'peakStart' => _cfg!.energyPeakStart,
      'peakEnd' => _cfg!.energyPeakEnd,
      'valleyStart' => _cfg!.energyValleyStart,
      'valleyEnd' => _cfg!.energyValleyEnd,
      _ => _cfg!.usableStart,
    };
    final picked = await showTimePicker(context: context, initialTime: current);
    if (picked == null || !mounted) return;
    setState(() {
      _cfg = switch (field) {
        'usableStart' => _cfg!.copyWith(usableStart: picked),
        'usableEnd' => _cfg!.copyWith(usableEnd: picked),
        'peakStart' => _cfg!.copyWith(energyPeakStart: picked),
        'peakEnd' => _cfg!.copyWith(energyPeakEnd: picked),
        'valleyStart' => _cfg!.copyWith(energyValleyStart: picked),
        'valleyEnd' => _cfg!.copyWith(energyValleyEnd: picked),
        _ => _cfg,
      };
    });
  }

  Widget _timeTile(String label, String field, TimeOfDay time) => ListTile(
        title: Text(label),
        trailing: Text(
            '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}',
            style: const TextStyle(
                color: Color(0xFFA78BFA), fontWeight: FontWeight.bold)),
        onTap: () => _pickTime(field),
      );

  @override
  Widget build(BuildContext context) {
    if (_cfg == null) return const Center(child: CircularProgressIndicator());
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: const Text('Ajustes',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        actions: [
          TextButton(
            onPressed: _saving ? null : _save,
            child: Text(_saving ? 'Guardando…' : 'Guardar',
                style: const TextStyle(color: Color(0xFF7C6AF7))),
          ),
        ],
      ),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        // Horas usables
        Card(
            child: Column(children: [
          const ListTile(
              title: Text('⏰ Horas usables',
                  style: TextStyle(fontWeight: FontWeight.bold))),
          _timeTile('Inicio del día', 'usableStart', _cfg!.usableStart),
          _timeTile('Fin del día', 'usableEnd', _cfg!.usableEnd),
        ])),
        const SizedBox(height: 12),

        // Cambios de registro
        Card(
            child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('🔁 Cambios de registro',
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 12),
                      Text('Máximo por día: ${_cfg!.maxContextSwitches}',
                          style: const TextStyle(color: Color(0xFF9090A8))),
                      Slider(
                        value: _cfg!.maxContextSwitches.toDouble(),
                        min: 2,
                        max: 20,
                        divisions: 18,
                        onChanged: (v) => setState(() => _cfg =
                            _cfg!.copyWith(maxContextSwitches: v.round())),
                      ),
                      Text(
                          'Buffer de transición: ${_cfg!.transitionBufferMinutes} min',
                          style: const TextStyle(color: Color(0xFF9090A8))),
                      Slider(
                        value: _cfg!.transitionBufferMinutes.toDouble(),
                        min: 0,
                        max: 30,
                        divisions: 30,
                        onChanged: (v) => setState(() => _cfg =
                            _cfg!.copyWith(transitionBufferMinutes: v.round())),
                      ),
                    ]))),
        const SizedBox(height: 12),

        // Energía
        Card(
            child: Column(children: [
          const ListTile(
              title: Text('⚡ Energía',
                  style: TextStyle(fontWeight: FontWeight.bold))),
          _timeTile('Pico inicio', 'peakStart', _cfg!.energyPeakStart),
          _timeTile('Pico fin', 'peakEnd', _cfg!.energyPeakEnd),
          _timeTile('Valle inicio', 'valleyStart', _cfg!.energyValleyStart),
          _timeTile('Valle fin', 'valleyEnd', _cfg!.energyValleyEnd),
        ])),
        const SizedBox(height: 12),

        // Activación por defecto
        Card(
            child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('🌅 Activación por defecto',
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 12),
                      ActivationChips(
                        selected: _cfg!.defaultActivation,
                        onChanged: (l) => setState(
                            () => _cfg = _cfg!.copyWith(defaultActivation: l)),
                        usableMinutes: TimeUtils.usableMinutes(_cfg!),
                      ),
                    ]))),
        const SizedBox(height: 12),

        // IA
        Card(
            child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('🤖 Proveedor de IA',
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 12),
                      SegmentedButton<AIProvider>(
                        segments: const [
                          ButtonSegment(
                              value: AIProvider.anthropic,
                              label: Text('Claude')),
                          ButtonSegment(
                              value: AIProvider.openai, label: Text('GPT')),
                        ],
                        selected: {_cfg!.aiProvider},
                        onSelectionChanged: (s) => setState(() {
                          _cfg = _cfg!.copyWith(
                            aiProvider: s.first,
                            aiModel: s.first == AIProvider.anthropic
                                ? 'claude-opus-4-5'
                                : 'gpt-4o',
                          );
                          _keyCtrl.clear();
                        }),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: _keyCtrl,
                        obscureText: true,
                        decoration: InputDecoration(
                          labelText:
                              'API Key de ${_cfg!.aiProvider == AIProvider.anthropic ? "Anthropic" : "OpenAI"}',
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        decoration: const InputDecoration(labelText: 'Modelo'),
                        controller: TextEditingController(text: _cfg!.aiModel),
                        onChanged: (v) => _cfg = _cfg!.copyWith(aiModel: v),
                      ),
                    ]))),
        const SizedBox(height: 32),
      ]),
    );
  }
}
