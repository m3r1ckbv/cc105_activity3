import 'package:flutter/material.dart';

import '../screens/updateStatus.dart';

class TaskItem {
  TaskItem(this.id, this.title, {this.status = "Pending"});
  final int id;
  final String title;
  String status;
}

class TaskDetail extends StatefulWidget {
  final TaskItem task;

  const TaskDetail({super.key, required this.task});

  @override
  State<TaskDetail> createState() => _TaskDetailState();
}

String status = "Pending";

class _TaskDetailState extends State<TaskDetail> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Task Detail"), centerTitle: true),
      body: Column(
        children: [
          ListTile(
            title: Text(
              widget.task.title,
              style: const TextStyle(fontSize: 20),
            ),
            subtitle: Text("Status: $status"),
          ),
          Container(
            margin: EdgeInsets.all(10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                ElevatedButton(
                  onPressed: () async {
                    final result = await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => UpdateStatus(widget.task.title),
                      ),
                    );
                    if (result != null) {
                      setState(() {
                        widget.task.status = result;
                      });
                      Navigator.pop(context, result);
                    }
                  },
                  child: const Text("Update Status"),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
