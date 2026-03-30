import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/task_model.dart';

class EditTaskScreen extends StatefulWidget {
  final Task task;

  const EditTaskScreen({super.key, required this.task});

  @override
  State<EditTaskScreen> createState() => _EditTaskScreenState();
}

class _EditTaskScreenState extends State<EditTaskScreen> {
  final _formKey = GlobalKey<FormState>();

  late String title;
  late String description;
  late String status;
  DateTime? dueDate;

  final ApiService api = ApiService();

  @override
  void initState() {
    super.initState();
    title = widget.task.title;
    description = widget.task.description;
    status = widget.task.status;
    dueDate = DateTime.parse(widget.task.dueDate);
  }

  Future<void> updateTask() async {
    if (_formKey.currentState!.validate() && dueDate != null) {
      _formKey.currentState!.save();

      await api.updateTask(widget.task.id!, {
        "title": title,
        "description": description,
        "due_date": dueDate!.toIso8601String(),
        "status": status,
        "blocked_by": widget.task.blockedBy,
      });

      Navigator.pop(context, true);
    }
  }

  Future<void> pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: dueDate ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );

    if (picked != null) {
      setState(() => dueDate = picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Edit Task")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // Title
              TextFormField(
                initialValue: title,
                decoration: const InputDecoration(labelText: "Title"),
                validator: (value) =>
                    value!.isEmpty ? "Enter title" : null,
                onSaved: (value) => title = value!,
              ),

              // Description
              TextFormField(
                initialValue: description,
                decoration: const InputDecoration(labelText: "Description"),
                validator: (value) =>
                    value!.isEmpty ? "Enter description" : null,
                onSaved: (value) => description = value!,
              ),

              const SizedBox(height: 10),

              // Date Picker
              Row(
                children: [
                  Expanded(
                    child: Text(
                      dueDate == null
                          ? "No date selected"
                          : dueDate.toString().split(" ")[0],
                    ),
                  ),
                  ElevatedButton(
                    onPressed: pickDate,
                    child: const Text("Pick Date"),
                  ),
                ],
              ),

              const SizedBox(height: 10),

              // Status Dropdown
              DropdownButtonFormField(
                initialValue: status,
                items: ["To-Do", "In Progress", "Done"]
                    .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                    .toList(),
                onChanged: (value) => status = value!,
                decoration: const InputDecoration(labelText: "Status"),
              ),

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: updateTask,
                child: const Text("Update Task"),
              )
            ],
          ),
        ),
      ),
    );
  }
}