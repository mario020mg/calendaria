import 'package:flutter/material.dart';
import '../db/database.dart';
import '../models/models.dart';
import '../services/ai_service.dart';
import '../widgets/objective_card.dart';
import 'objective_detail_screen.dart';
import 'objective_form_screen.dart';

class ObjectivesScreen extends StatefulWidget {
  final AiService aiService;
  const ObjectivesScreen({super.key, required this.aiService});

  @override
  State<ObjectivesScreen> createState() => _ObjectivesScreenState();
}

class _ObjectivesScreenState extends State<ObjectivesScreen> {
  List<Objective> _objectives = [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final m = await AppDatabase.instance.getObjectives();
    if (mounted) setState(() => _objectives = m);
  }

  Future<void> _openEdit(Objective objective) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ObjectiveFormScreen(
          aiService: widget.aiService,
          objective: objective, // ← modo edición
        ),
      ),
    );
    _load();
  }

  Future<void> _confirmDelete(Objective objective) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Eliminar objetivo'),
        content: Text(
            '¿Eliminar "${objective.name}"? Esta acción no se puede deshacer.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );
    if (ok == true) {
      await AppDatabase.instance.deleteObjective(objective.id!);
      _load();
    }
  }

  void _showOptions(BuildContext context, Objective objective) {
    showModalBottomSheet(
      context: context,
      builder: (_) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.edit_outlined),
              title: const Text('Editar'),
              onTap: () {
                Navigator.pop(context);
                _openEdit(objective);
              },
            ),
            ListTile(
              leading: const Icon(Icons.delete_outline, color: Colors.red),
              title:
                  const Text('Eliminar', style: TextStyle(color: Colors.red)),
              onTap: () {
                Navigator.pop(context);
                _confirmDelete(objective);
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        centerTitle: true,
        title: const Text('Objetivos',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      ObjectiveFormScreen(aiService: widget.aiService),
                ),
              );
              _load();
            },
          ),
        ],
      ),
      body: _objectives.isEmpty
          ? const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('📈', style: TextStyle(fontSize: 48)),
                  SizedBox(height: 12),
                  Text('Sin objetivos aún.',
                      style: TextStyle(color: Color(0xFF9090A8))),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _objectives.length,
              itemBuilder: (_, i) => GestureDetector(
                onTap: () async {
                  await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          ObjectiveDetailScreen(objective: _objectives[i]),
                    ),
                  );
                  _load();
                },
                onLongPress: () =>
                    _showOptions(context, _objectives[i]), // ← nuevo
                child: ObjectiveCard(objective: _objectives[i]),
              ),
            ),
    );
  }
}
