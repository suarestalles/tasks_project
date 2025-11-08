import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:minicurso_secomp_2025/task/models/task_model.dart';
import 'package:minicurso_secomp_2025/task/repositories/task_repository.dart';

class TaskListController extends GetxController {

  Future<List<TaskModel>?> findAll() async {
    final repository = Get.find<TaskRepository>();
    return repository.tasks;
  }

  Future<void> finisher(int taskId) async {
    try {
      final repository = Get.find<TaskRepository>();
      final task = repository.tasks?.firstWhere((t) => t.id == taskId);
      task?.executed = true;
      Get.showSnackbar(GetSnackBar(
        title: 'Tarefa registrada com sucesso!',
        message: 'A tarefa ${task?.description} foi registrada com sucesso!',
        backgroundColor: Colors.lightGreen,
        duration: Duration(seconds: 2),
      ));
      update();
    } catch (e) {
      Get.showSnackbar(GetSnackBar(
        title: 'Erro!',
        message: 'Erro ao finalizar a tarefa => ${e.toString()}',
        backgroundColor: Colors.red,
        duration: Duration(seconds: 2),
      ));
    }
  }

  Future<void> delete(int taskId) async {
    try {
      final repository = Get.find<TaskRepository>();
      repository.tasks?.removeWhere((t) => t.id == taskId);
      Get.showSnackbar(GetSnackBar(
        title: 'Tarefa removida com sucesso!',
        message: 'A tarefa foi removida com sucesso!',
        backgroundColor: Colors.lightGreen,
        duration: Duration(seconds: 2),
      ));
      update();
    } catch (e) {
      Get.showSnackbar(GetSnackBar(
        title: 'Erro!',
        message: 'Erro ao remover a tarefa => ${e.toString()}',
        backgroundColor: Colors.red,
        duration: Duration(seconds: 2),
      ));
    }
  }

}