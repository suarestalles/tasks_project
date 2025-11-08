import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:minicurso_secomp_2025/task/models/task_model.dart';
import 'package:minicurso_secomp_2025/task/pages/task_list.dart';
import 'package:minicurso_secomp_2025/task/repositories/task_repository.dart';

class TaskFormController extends GetxController {

  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final idController = TextEditingController();
  final descriptionController = TextEditingController();
  final scheduleDateController = TextEditingController();

  DateTime? scheduleDate;

  RxBool? executed = false.obs;
  RxBool? dateSelected = false.obs;

  Future<TaskModel?> show(int taskId) async {
    try {
      final task = Get.find<TaskRepository>().tasks?.firstWhere((t) => t.id == taskId);
      fillAllFields(task!);
      return task;
    } catch (e) {
      Get.showSnackbar(GetSnackBar(
        title: 'Erro!',
        message: 'Erro ao buscar a tarefa => ${e.toString()}',
        backgroundColor: Colors.red,
        duration: Duration(seconds: 2),
      ));
      return null;
    }

  }

  Future<void> save() async {
    final task = TaskModel(
      id: int.tryParse(idController.text),
      description: descriptionController.text,
      executed: false,
      scheduleDate: scheduleDate,
    );
    Get.lazyPut(() => TaskRepository());
    final repository = Get.find<TaskRepository>();
    repository.tasks?.add(task);
    clearAllFields();
    Get.to(() => TaskList());
  }

  Future<void> edit(int taskId) async {
    try {
      final repository = Get.find<TaskRepository>();
      final task = repository.tasks?.firstWhere((t) => t.id == taskId);
      task?.id = int.tryParse(idController.text);
      task?.description = descriptionController.text;
      task?.executed = executed?.value;
      task?.scheduleDate = scheduleDate;

      clearAllFields();
      Get.showSnackbar(GetSnackBar(
        title: 'Tarefa atualizada com sucesso!',
        message: 'A tarefa ${task?.description} foi atualizada com sucesso!',
        backgroundColor: Colors.lightBlue,
        duration: Duration(seconds: 2),
      ));
    } catch (e) {
      Get.showSnackbar(GetSnackBar(
        title: 'Erro!',
        message: 'Erro ao atualizar a tarefa => ${e.toString()}',
        backgroundColor: Colors.red,
        duration: Duration(seconds: 2),
      ));
    }
  }

  clearAllFields() {
    idController.clear();
    descriptionController.clear();
    scheduleDateController.clear();
    dateSelected?.value = false;
    executed?.value = false;
    scheduleDate = null;
  }

  fillAllFields(TaskModel task) {
    idController.text = task.id.toString();
    descriptionController.text = task.description ?? '';
    scheduleDateController.text = DateFormat('dd/MM/yyyy').format(task.scheduleDate!);
    executed?.value = task.executed ?? false;
  }

}