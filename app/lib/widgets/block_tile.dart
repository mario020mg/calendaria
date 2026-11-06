import 'package:flutter/material.dart';
import '../l10n/l10n.dart';
import '../models/models.dart';

class BlockTile extends StatelessWidget {
  final DayBlock block;
  const BlockTile({super.key, required this.block});

  @override
  Widget build(BuildContext context) {
    final color = block.action.color;
    final start =
        '${block.start.hour.toString().padLeft(2, '0')}:${block.start.minute.toString().padLeft(2, '0')}';
    final end =
        '${block.end.hour.toString().padLeft(2, '0')}:${block.end.minute.toString().padLeft(2, '0')}';
    final label = block.description.isNotEmpty
        ? block.description
        : block.action.localized(context.l10n);
    return Semantics(
      label: [
        '$start – $end',
        label,
        if (!block.isFree && block.isDone) context.l10n.guideDone,
      ].join(', '),
      readOnly: true,
      child: ExcludeSemantics(
        child: Container(
          margin: const EdgeInsets.symmetric(vertical: 2),
          decoration: BoxDecoration(
            color: const Color(0xFF24242F),
            borderRadius: BorderRadius.circular(10),
            border: Border(left: BorderSide(color: color, width: 4)),
          ),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
            child: Row(children: [
              Expanded(
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                    Text('$start – $end',
                        style: const TextStyle(
                            fontSize: 12, color: Color(0xFF9090A8))),
                    const SizedBox(height: 2),
                    Text('${block.action.icon}  $label',
                        style: const TextStyle(
                            fontSize: 14, fontWeight: FontWeight.w500)),
                  ])),
              if (block.isFree)
                const Icon(Icons.cloud_outlined,
                    size: 16, color: Color(0xFF5A5A72)),
            ]),
          ),
        ),
      ),
    );
  }
}
