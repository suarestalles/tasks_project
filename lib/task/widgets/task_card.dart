import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:minicurso_secomp_2025/task/controllers/task_list_controller.dart';
import 'package:minicurso_secomp_2025/task/models/task_model.dart';
import 'package:minicurso_secomp_2025/task/pages/task_form.dart';

class TaskCard extends StatefulWidget {
  final TaskModel? task;
  const TaskCard({super.key, this.task});

  @override
  State<TaskCard> createState() => _TaskCardState();
}

class _TaskCardState extends State<TaskCard> {
  @override
  Widget build(BuildContext context) {
    final taskListController = Get.find<TaskListController>();
    return Material(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Card(
          shadowColor: Colors.black,
          elevation: 2,
          color: Colors.white,
          child: Container(
            width: MediaQuery.of(context).size.width,
            padding: const EdgeInsets.all(8.0),
            color: widget.task?.executed == true
              ? Colors.green[100]
              : Colors.amber[100],
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          'Tarefa: ',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text(widget.task?.description ?? '-'),
                      ],
                    ),
                    Row(
                      children: [
                        Text(
                          'Data: ',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text(DateFormat.yMMMMd('pt_BR').format(widget.task?.scheduleDate ?? DateTime.now())),
                      ],
                    ),
                  ],
                ),
                Row(
                  children: [
                    if (widget.task?.executed != true)
                      IconButton(
                        onPressed: () async => await taskListController.finisher(widget.task?.id ?? 0),
                        icon: Icon(
                          Icons.check_circle,
                          color: Colors.green,
                        ),
                      ),
                    IconButton(
                      onPressed: () async => Get.to(() => TaskForm(taskId: widget.task?.id ?? 0)),
                      icon: Icon(
                        Icons.edit,
                        color: Colors.blue,
                      ),
                    ),
                    IconButton(
                      onPressed: () async => await taskListController.delete(widget.task?.id ?? 0),
                      icon: Icon(
                        Icons.remove_circle,
                        color: Colors.red,
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}