import 'package:material_ui/material_ui.dart';

import '../utils/formatters.dart';

// Колку време преостанува до испитот, во формат "X дена, Y часа".
class TimeLeftCard extends StatelessWidget {
  final Duration timeLeft;

  const TimeLeftCard({super.key, required this.timeLeft});

  @override
  Widget build(BuildContext context) {
    final isPast = timeLeft.isNegative;
    final color = isPast ? Colors.grey : Colors.indigo;

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.3),
            blurRadius: 10,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Column(
        children: [
          Icon(
            isPast ? Icons.history : Icons.hourglass_bottom,
            color: Colors.white,
            size: 32,
          ),
          const SizedBox(height: 8),
          Text(
            isPast ? 'Испитот е завршен' : 'Преостанато време до испитот',
            style: const TextStyle(color: Colors.white70, fontSize: 16),
          ),
          const SizedBox(height: 4),
          Text(
            isPast
                ? 'пред ${formatTimeLeft(-timeLeft)}'
                : formatTimeLeft(timeLeft),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
