import 'package:material_ui/material_ui.dart';

import '../models/exam.dart';
import '../widgets/detail_data.dart';
import '../widgets/detail_header.dart';
import '../widgets/time_left_card.dart';

class DetailsScreen extends StatelessWidget {
  const DetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final exam = ModalRoute.of(context)!.settings.arguments as Exam;

    return Scaffold(
      backgroundColor: Colors.indigo.shade50,
      appBar: AppBar(
        title: const Text('Детали за испит'),
        centerTitle: true,
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 24),
            DetailHeader(subjectName: exam.subjectName, isPast: exam.isPast),
            const SizedBox(height: 24),
            TimeLeftCard(timeLeft: exam.timeLeft),
            const SizedBox(height: 16),
            DetailData(exam: exam),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
