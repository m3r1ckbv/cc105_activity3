import 'package:cc105_activity3/screens/taskDetail.dart';
import 'package:flutter/material.dart';

const items = [
  TaskItem(1, 'Buy groceries'),
  TaskItem(2, 'Submit report'),
  TaskItem(3, 'Call client'),
  TaskItem(4, 'Review PR'),
];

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
        centerTitle: true,
      ),
      body: Center(
        child: ListView.builder(
          itemCount: 4,
          itemBuilder: (BuildContext context, int index) {
            return ListTile(
              title: Column(
                children: [
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () async {
                        final result = await Navigator.push(context,
                          MaterialPageRoute(builder: (context) => TaskDetail(task: items[index])),
                        );
                        print('User picked: $result');
                      },
                      child: Text(items[index].title),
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