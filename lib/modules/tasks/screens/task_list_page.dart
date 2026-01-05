import 'package:flutter/material.dart';

class TaskListPage extends StatelessWidget {
  const TaskListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Center(child: Text('Lista de Tarefas'))),
      body: Center(
        child: Text(
          'Página de Lista de Tarefas',
          style: TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}
