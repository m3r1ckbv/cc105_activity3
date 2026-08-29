import 'package:flutter/material.dart';

class UpdateStatus extends StatefulWidget {
  final String taskTitle;

  const UpdateStatus(this.taskTitle, {super.key});

  @override
  State<UpdateStatus> createState() => _UpdateStatusState();
}

class _UpdateStatusState extends State<UpdateStatus> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Update Status"),
        centerTitle: true,
        
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ListTile(
              title: Text(
                widget.taskTitle,
                style: const TextStyle(fontSize: 20),
              ),
            ),
            Column(
              children: [
                ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context, "Complete");
                  },
                  child: const Text("Mark Complete"),
                ),
                const SizedBox(height: 10),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context, "Pending");
                    },
                    child: const Text("Mark Pending"),
                  )
              ],
            ),
          ],
        ),
      ),
    );
  }
}
