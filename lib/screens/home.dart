import 'package:material_ui/material_ui.dart';

import '../data/exams_data.dart';
import '../models/exam.dart';
import '../widgets/exam_count_badge.dart';
import '../widgets/exam_list.dart';

class HomeScreen extends StatefulWidget {
  final String title;

  const HomeScreen({super.key, required this.title});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Копија од статичките податоци, подредена хронолошки по датум.
  final List<Exam> _exams = [...examsData]
    ..sort((a, b) => a.dateTime.compareTo(b.dateTime));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: ExamList(exams: _exams),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Center(
            heightFactor: 1,
            child: ExamCountBadge(count: _exams.length),
          ),
        ),
      ),
    );
  }
}
