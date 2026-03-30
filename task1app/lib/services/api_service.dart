import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  
  final String baseUrl = "http://localhost:8000";

  
  Future<List<dynamic>> getTasks() async {
    try {
      final res = await http.get(Uri.parse("$baseUrl/tasks"));

      print("GET STATUS: ${res.statusCode}");
      print("GET BODY: ${res.body}");

      if (res.statusCode == 200) {
        return jsonDecode(res.body);
      } else {
        throw Exception("Server error: ${res.statusCode}");
      }
    } catch (e) {
      print("GET ERROR: $e");

      
      throw Exception("Unable to connect to server");
    }
  }

  
  Future<void> createTask(Map data) async {
    try {
      final res = await http.post(
        Uri.parse("$baseUrl/tasks"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(data),
      );

      print("POST STATUS: ${res.statusCode}");
      print("POST BODY: ${res.body}");

      if (res.statusCode != 200 && res.statusCode != 201) {
        throw Exception("Create failed: ${res.body}");
      }
    } catch (e) {
      print("POST ERROR: $e");
      throw Exception("Failed to create task");
    }
  }


  Future<void> updateTask(int id, Map data) async {
    try {
      final res = await http.put(
        Uri.parse("$baseUrl/tasks/$id"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(data),
      );

      print("PUT STATUS: ${res.statusCode}");
      print("PUT BODY: ${res.body}");

      if (res.statusCode != 200) {
        throw Exception("Update failed: ${res.body}");
      }
    } catch (e) {
      print("PUT ERROR: $e");
      throw Exception("Failed to update task");
    }
  }

  
  Future<void> deleteTask(int id) async {
    try {
      final res = await http.delete(
        Uri.parse("$baseUrl/tasks/$id"),
      );

      print("DELETE STATUS: ${res.statusCode}");

      if (res.statusCode != 200) {
        throw Exception("Delete failed");
      }
    } catch (e) {
      print("DELETE ERROR: $e");
      throw Exception("Failed to delete task");
    }
  }
}