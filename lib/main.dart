import 'package:flutter/material.dart';
import 'screens/homePage.dart';
import 'screens/addTask.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Nav & Routing Demo',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
      ),  
      initialRoute: '/',
      routes: {
        '/': (context) => const HomePage(),
        '/addTask': (context) => const AddTask(),
      },
    );
  }
}