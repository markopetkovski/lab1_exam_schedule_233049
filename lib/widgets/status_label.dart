import 'package:material_ui/material_ui.dart';

// Мала ознака "Поминат" / "Претстои".
class StatusLabel extends StatelessWidget {
  final bool isPast;

  const StatusLabel({super.key, required this.isPast});

  @override
  Widget build(BuildContext context) {
    final color = isPast ? Colors.grey.shade600 : Colors.green.shade700;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isPast ? Icons.check_circle_outline : Icons.schedule,
            size: 14,
            color: color,
          ),
          const SizedBox(width: 4),
          Text(
            isPast ? 'Поминат' : 'Претстои',
            style: TextStyle(
              color: color,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
