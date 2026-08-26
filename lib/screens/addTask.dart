import 'package:flutter/material.dart';


class TaskItem {
  const TaskItem(this.id, this.title);
  final int id;
  final String title;
}

const items = [
  TaskItem(1, 'Buy groceries'),
  TaskItem(2, 'Finish CC105 assignment'),
  TaskItem(3, 'Call the dentist'),
];


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // optional
      home: const AddTask(),
    );
  }
}

class AddTask extends StatefulWidget {
  const AddTask({super.key});

  @override
  State<AddTask> createState() => _AddTaskState();
}

class _AddTaskState extends State<AddTask>{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Task'),
      ),
      body: Center(
        child: ListView.builder(
          itemCount: 3,
          itemBuilder: (BuildContext context, int index) {
            return ListTile(
              title: Column(
                children: [
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        debugPrint('Button Pressed!');
                      },
                      child: const Text('Submit'),
                    ),
                  ),
                ],
              )
            );
          },
          
        ),
      ),
    );
  }
}

