import 'package:material_ui/material_ui.dart';

import '../models/exam.dart';
import '../utils/formatters.dart';

// Бела картичка со сите податоци за испитот.
class DetailData extends StatelessWidget {
  final Exam exam;

  const DetailData({super.key, required this.exam});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Информации',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          _infoRow(Icons.menu_book, 'Предмет', exam.subjectName),
          _infoRow(Icons.calendar_today, 'Датум', formatDate(exam.dateTime)),
          _infoRow(Icons.today, 'Ден', formatWeekday(exam.dateTime)),
          _infoRow(Icons.access_time, 'Време', formatTime(exam.dateTime)),
          const SizedBox(height: 8),
          const Row(
            children: [
              Icon(Icons.meeting_room, size: 20, color: Colors.indigo),
              SizedBox(width: 10),
              Text(
                'Простории',
                style: TextStyle(color: Colors.grey, fontSize: 16),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: exam.rooms
                .map(
                  (room) => Chip(
                    avatar: const Icon(Icons.location_on, size: 18),
                    label: Text(room),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }

  Widget _infoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: Colors.indigo),
          const SizedBox(width: 10),
          Text(label, style: const TextStyle(color: Colors.grey, fontSize: 16)),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }
}
