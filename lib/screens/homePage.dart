import 'package:flutter/material.dart';

class Item {
  const Item(this.id, this.title);
  final int id;
  final String title;
}

const items = [
  Item(1, 'Buy groceries'),
  Item(2, 'Finish CC105 assignment'),
  Item(3, 'Call the dentist'),
];

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: const Text('Mini Task Tracker')
        ),
      body: Center(
        child: Column(
          children: [
            
          ]
        )
      ),
    );
  }
}
