import 'package:flutter/material.dart';
import 'screen/home_screen.dart';
import 'screen/add_task_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Task Manager',

      // ✅ Remove debug banner
      debugShowCheckedModeBanner: false,

      // 🎨 Theme (Modern UI)
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),

        appBarTheme: const AppBarTheme(centerTitle: true, elevation: 0),

        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        ),

        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
      ),

      // 🏠 Initial Screen
      initialRoute: "/",

      // 🔁 Routes
      routes: {
        "/": (context) => const HomeScreen(),
        "/add": (context) => const AddTaskScreen(),
      },
    );
  }
}
