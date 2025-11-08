import 'package:get/get.dart';
import 'package:minicurso_secomp_2025/task/models/task_model.dart';
import 'package:minicurso_secomp_2025/task/repositories/task_repository.dart';

class TaskListController extends GetxController {

  Future<List<TaskModel>?> findAll() async {
    final repository = Get.find<TaskRepository>();
    return repository.tasks;
  }

}