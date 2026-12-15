import 'package:material_ui/material_ui.dart';

import 'status_label.dart';

// Горниот дел од деталниот преглед: икона, име на предмет и статус.
class DetailHeader extends StatelessWidget {
  final String subjectName;
  final bool isPast;

  const DetailHeader({
    super.key,
    required this.subjectName,
    required this.isPast,
  });

  @override
  Widget build(BuildContext context) {
    final accentColor = isPast ? Colors.grey : Colors.indigo;

    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: accentColor.withValues(alpha: 0.2),
                blurRadius: 20,
                spreadRadius: 5,
              ),
            ],
          ),
          child: Icon(Icons.school, size: 56, color: accentColor),
        ),
        const SizedBox(height: 16),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Text(
            subjectName,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
        ),
        const SizedBox(height: 8),
        StatusLabel(isPast: isPast),
      ],
    );
  }
}
