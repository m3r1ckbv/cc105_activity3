import 'package:cc105_activity3/screens/updateStatus.dart';
import 'package:flutter/material.dart';
import 'package:cc105_activity3/screens/taskDetail.dart';


class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<TaskItem> tasks = [];

  void _updateTaskStatus(TaskItem task, String newStatus) {
    setState(() {
      task.status = newStatus;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mini Task Tracker'), centerTitle: true),
      body: tasks.isEmpty
          ? const Center(child: Text("No tasks yet"))
          : ListView.builder(
              itemCount: tasks.length,
              itemBuilder: (context, index) {
                final task = tasks[index];
                return ListTile(
                  trailing: Icon(
                    task.status == "Complete"
                        ? Icons.check_circle
                        : Icons.radio_button_unchecked,
                    color: task.status == "Complete" ? Colors.green : Colors.grey,
                  ),
                  title: Text(task.title),
                  subtitle: Text("Status: ${task.status}"),
                  onTap: () async {
                    final result = await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => TaskDetail(task: task),
                      ),
                    );
                    if (result != null) {
                      _updateTaskStatus(task, result);
                    }
                  },
                );
              },
            ),
        floatingActionButton: FloatingActionButton(
          onPressed: () async {
            final newTask = await Navigator.pushNamed(context, '/addTask');

            if (newTask != null && newTask is TaskItem) {
              final chosenStatus = await Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => UpdateStatus(newTask.title)),
              );
              if (chosenStatus != null && chosenStatus is String) {
                setState(() {
                  tasks.add(TaskItem(tasks.length + 1, newTask.title, status: chosenStatus));
                });
              }
            }
          },
          child: const Icon(Icons.add),
        ),

    );
  }
}
