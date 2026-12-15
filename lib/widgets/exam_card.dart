import 'package:material_ui/material_ui.dart';

import '../models/exam.dart';
import '../utils/formatters.dart';
import 'status_label.dart';

class ExamCard extends StatelessWidget {
  final Exam exam;

  const ExamCard({super.key, required this.exam});

  @override
  Widget build(BuildContext context) {
    final isPast = exam.isPast;
    // Различни бои за поминати и идни испити.
    final accentColor = isPast ? Colors.grey : Colors.indigo;
    final backgroundColor = isPast
        ? Colors.grey.shade200
        : Colors.indigo.shade50;
    final textColor = isPast ? Colors.grey.shade700 : Colors.black87;

    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, '/details', arguments: exam);
      },
      child: Card(
        color: backgroundColor,
        margin: const EdgeInsets.symmetric(vertical: 6),
        shape: RoundedRectangleBorder(
          side: BorderSide(color: accentColor.shade300, width: 2),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.menu_book, color: accentColor.shade700),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      exam.subjectName,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: textColor,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  StatusLabel(isPast: isPast),
                ],
              ),
              const Divider(height: 20),
              // Датум и време во ист ред, простории во посебен ред.
              Wrap(
                spacing: 16,
                runSpacing: 6,
                children: [
                  _infoItem(
                    Icons.calendar_today,
                    '${formatDate(exam.dateTime)} (${formatWeekday(exam.dateTime)})',
                    accentColor,
                    textColor,
                  ),
                  _infoItem(
                    Icons.access_time,
                    formatTime(exam.dateTime),
                    accentColor,
                    textColor,
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  Icon(
                    Icons.meeting_room,
                    size: 18,
                    color: accentColor.shade400,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      exam.rooms.join(', '),
                      style: TextStyle(fontSize: 15, color: textColor),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _infoItem(
    IconData icon,
    String text,
    MaterialColor iconColor,
    Color textColor,
  ) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 18, color: iconColor.shade400),
        const SizedBox(width: 8),
        Text(text, style: TextStyle(fontSize: 15, color: textColor)),
      ],
    );
  }
}
