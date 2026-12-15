const List<String> _weekdays = [
  'Понеделник',
  'Вторник',
  'Среда',
  'Четврток',
  'Петок',
  'Сабота',
  'Недела',
];

String _twoDigits(int n) => n.toString().padLeft(2, '0');

// 20.01.2027
String formatDate(DateTime date) =>
    '${_twoDigits(date.day)}.${_twoDigits(date.month)}.${date.year}';

// 09:00
String formatTime(DateTime date) =>
    '${_twoDigits(date.hour)}:${_twoDigits(date.minute)}';

// Среда
String formatWeekday(DateTime date) => _weekdays[date.weekday - 1];

// "X дена, Y часа"
String formatTimeLeft(Duration duration) {
  final days = duration.inDays;
  final hours = duration.inHours % 24;
  final dayWord = days == 1 ? 'ден' : 'дена';
  final hourWord = hours == 1 ? 'час' : 'часа';
  return '$days $dayWord, $hours $hourWord';
}
