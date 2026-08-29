import 'package:flutter/material.dart';

class TaskItem {
  const TaskItem(this.id, this.title);
  final int id;
  final String title;
}

const items = [
  TaskItem(1, 'Buy groceries'),
  TaskItem(2, 'Submit report'),
  TaskItem(3, 'Call client'),
  TaskItem(4, 'Review PR'),
];

class TaskDetail extends StatefulWidget {
  final TaskItem task;

  const TaskDetail({super.key, required this.task});

  @override
  State<TaskDetail> createState() => _TaskDetailState();
} String status = "Pending";

class _TaskDetailState extends State<TaskDetail>{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Task Detail"),
        centerTitle: true,
      ),
      body: Column(
        children: [
          ListTile(
            title: Text(
              widget.task.title,
              style: const TextStyle(fontSize: 20),
            ),
            subtitle: Text("Status: $status"),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pushNamed(context, 'done');
            },
            child: const Text("Mark as Done"),
          ),
        ],
      ),

    );

  }

}