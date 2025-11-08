import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:minicurso_secomp_2025/task/models/task_model.dart';
import 'package:minicurso_secomp_2025/task/repositories/task_repository.dart';

class TaskFormController extends GetxController {

  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final idController = TextEditingController();
  final descriptionController = TextEditingController();
  final scheduleDateController = TextEditingController();

  DateTime? scheduleDate;

  RxBool? executed = false.obs;
  RxBool? dateSelected = false.obs;

  Future<List<TaskModel>?> save() async {
    final task = TaskModel(
      id: int.tryParse(idController.text),
      description: descriptionController.text,
      executed: false,
      scheduleDate: scheduleDate,
    );
    Get.lazyPut(() => TaskRepository());
    final repository = Get.find<TaskRepository>();
    repository.tasks?.add(task);
    return repository.tasks;
  }

}