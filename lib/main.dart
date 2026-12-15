import 'package:material_ui/material_ui.dart';

import 'screens/details.dart';
import 'screens/home.dart';

const String indexNumber = '233049';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Распоред за испити',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) =>
            const HomeScreen(title: 'Распоред за испити - $indexNumber'),
        '/details': (context) => const DetailsScreen(),
      },
    );
  }
}
