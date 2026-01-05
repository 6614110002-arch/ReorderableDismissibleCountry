import 'package:flutter/material.dart';
import 'package:task_manager_lab_8/reorderable_dismissible_country.dart';
import 'screens/task_list_screen.dart';


void main() {
  runApp(const TaskManagerApp());
}

class TaskManagerApp extends StatelessWidget {
  const TaskManagerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),

      // 👇 สลับตรงนี้
      home: const ReorderableDismissibleCountry(),
      // home: const TaskListScreen(),
    );
  }
}
