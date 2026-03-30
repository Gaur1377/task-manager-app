import 'package:flutter/material.dart';
import '../services/api_service.dart';

class AddTaskScreen extends StatefulWidget {
  const AddTaskScreen({super.key});

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  final _formKey = GlobalKey<FormState>();

  String title = "";
  String description = "";
  String status = "To-Do";
  DateTime? dueDate;

  bool isLoading = false; 
  final ApiService api = ApiService();

  Future<void> submitTask() async {
    
    if (!_formKey.currentState!.validate()) return;

    
    if (dueDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please select a due date")),
      );
      return;
    }

    _formKey.currentState!.save();

    
    print({
      "title": title,
      "description": description,
      "due_date": dueDate!.toIso8601String().split("T")[0],
      "status": status,
    });

    setState(() => isLoading = true);

    try {
      await api.createTask({
        "title": title,
        "description": description,
        "due_date": dueDate!.toIso8601String().split("T")[0],
        "status": status,
        "blocked_by": null,
      });

      Navigator.pop(context, true);
    } catch (e) {
      print("CREATE ERROR: $e");

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e")),
      );
    }

    setState(() => isLoading = false);
  }

  Future<void> pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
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
      appBar: AppBar(title: const Text("Add Task")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // Title
              TextFormField(
                decoration: const InputDecoration(labelText: "Title"),
                validator: (value) =>
                    value!.isEmpty ? "Enter title" : null,
                onSaved: (value) => title = value!,
              ),

              // Description
              TextFormField(
                decoration: const InputDecoration(labelText: "Description"),
                validator: (value) =>
                    value!.isEmpty ? "Enter description" : null,
                onSaved: (value) => description = value!,
              ),

              const SizedBox(height: 10),

              // 📅 Date Picker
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

              // 🎯 Status Dropdown
              DropdownButtonFormField(
                initialValue: status,
                items: ["To-Do", "In Progress", "Done"]
                    .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                    .toList(),
                onChanged: (value) => status = value!,
                decoration: const InputDecoration(labelText: "Status"),
              ),

              const SizedBox(height: 20),

              // 🚀 Submit Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: isLoading ? null : submitTask,
                  child: isLoading
                      ? const CircularProgressIndicator()
                      : const Text("Create Task"),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}