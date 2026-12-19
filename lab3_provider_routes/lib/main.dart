import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'controllers/container_dimension_controller.dart';
import 'screens/page1.dart';
import 'screens/page2.dart';
import 'screens/page3.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => ContainerDimensionController(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lab 3 - Provider & Routes',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.deepPurple, useMaterial3: true),
      initialRoute: '/',
      routes: {
        '/': (_) => const Page1(),
        '/second': (_) => const Page2(),
        '/third': (_) => const Page3(),
      },
    );
  }
}
