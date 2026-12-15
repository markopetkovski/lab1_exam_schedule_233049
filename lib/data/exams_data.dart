import '../models/exam.dart';

// Статички (hardcoded) податоци. Намерно не се подредени:
// почетниот екран ги подредува хронолошки.
final List<Exam> examsData = [
  Exam(
    subjectName: 'Мобилни информациски системи',
    dateTime: DateTime(2027, 1, 20, 9, 0),
    rooms: ['Лаб 138', 'Лаб 200АБ'],
  ),
  Exam(
    subjectName: 'Веб програмирање',
    dateTime: DateTime(2027, 1, 14, 12, 0),
    rooms: ['Лаб 2', 'Лаб 3'],
  ),
  Exam(
    subjectName: 'Оперативни системи',
    dateTime: DateTime(2026, 11, 27, 10, 0),
    rooms: ['АМФ ФИНКИ'],
  ),
  Exam(
    subjectName: 'Бази на податоци',
    dateTime: DateTime(2027, 1, 22, 14, 0),
    rooms: ['Б 3.2', 'Б 2.2'],
  ),
  Exam(
    subjectName: 'Компјутерски мрежи и безбедност',
    dateTime: DateTime(2026, 12, 4, 9, 0),
    rooms: ['Лаб 117'],
  ),
  Exam(
    subjectName: 'Вештачка интелигенција',
    dateTime: DateTime(2027, 1, 27, 11, 0),
    rooms: ['АМФ ТМФ', '315 ТМФ'],
  ),
  Exam(
    subjectName: 'Софтверско инженерство',
    dateTime: DateTime(2026, 12, 10, 13, 0),
    rooms: ['Б 1', 'Б 2.2'],
  ),
  Exam(
    subjectName: 'Дизајн на интеракцијата човек-компјутер',
    dateTime: DateTime(2027, 1, 18, 10, 0),
    rooms: ['Лаб 13'],
  ),
  Exam(
    subjectName: 'Машинско учење',
    dateTime: DateTime(2027, 2, 1, 9, 0),
    rooms: ['Лаб 138'],
  ),
  Exam(
    subjectName: 'Електронска и мобилна трговија',
    dateTime: DateTime(2026, 12, 11, 15, 0),
    rooms: ['Б 3.2'],
  ),
  Exam(
    subjectName: 'Дистрибуирани системи',
    dateTime: DateTime(2027, 1, 29, 13, 0),
    rooms: ['Лаб 2', 'Лаб 3', 'Лаб 12'],
  ),
  Exam(
    subjectName: 'Интернет технологии',
    dateTime: DateTime(2026, 12, 18, 12, 0),
    rooms: ['АМФ ФИНКИ'],
  ),
];
