import 'package:flutter/material.dart';
import 'package:my_app/counter/presentation/counter_screen.dart';
// import 'counter_1/app.dart';
import 'counter_1/core/di/injection_container.dart' as di;
Future <void> main() async{
   WidgetsFlutterBinding.ensureInitialized();
  await di.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const CounterScreen(),
    );
  }
}