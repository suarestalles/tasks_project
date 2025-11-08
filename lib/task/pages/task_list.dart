import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:minicurso_secomp_2025/task/controllers/task_list_controller.dart';
import 'package:minicurso_secomp_2025/task/pages/task_form.dart';
import 'package:minicurso_secomp_2025/task/widgets/task_card.dart';

class TaskList extends StatefulWidget {
  const TaskList({super.key});

  @override
  State<TaskList> createState() => _TaskListState();
}

class _TaskListState extends State<TaskList> {
  @override
  Widget build(BuildContext context) {
    Get.lazyPut(() => TaskListController());
    return GetBuilder(
      init: Get.find<TaskListController>(),
      builder: (controller) {
        return Scaffold(
          appBar: AppBar(
            title: Text('Lista de Tarefas'),
            titleTextStyle: TextStyle(
              fontWeight: FontWeight.bold,
            ),
            backgroundColor: Colors.amber,
          ),
          body: FutureBuilder(
            future: controller.findAll(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.done) {
                if (snapshot.hasData) {
                  final tasks = snapshot.data!;
                  return Column(
                    children: tasks.map((task) => TaskCard(task: task)).toList(),
                  );
                } else {
                  return const Center(child: Text('Nenhuma tarefa criada!'));
                }
              } else {
                return Center(child: CircularProgressIndicator());
              }
            },
          ),
          floatingActionButton: FloatingActionButton(
            onPressed: () {
              Get.dialog(Expanded(child: TaskForm()));
            },
            child: Icon(Icons.add),
          ),
        );
      },
    );
  }
}