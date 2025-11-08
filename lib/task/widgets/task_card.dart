import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:minicurso_secomp_2025/task/models/task_model.dart';

class TaskCard extends StatefulWidget {
  final TaskModel? task;
  const TaskCard({super.key, this.task});

  @override
  State<TaskCard> createState() => _TaskCardState();
}

class _TaskCardState extends State<TaskCard> {
  @override
  Widget build(BuildContext context) {
    return Material(
      child: Card(
        shadowColor: Colors.black,
        elevation: 2,
        color: Colors.white,
        child: Container(
          width: MediaQuery.of(context).size.width,
          padding: const EdgeInsets.all(8.0),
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
                  IconButton(
                    onPressed: () {},
                    icon: Icon(
                      Icons.check_circle,
                      color: Colors.green,
                    ),
                  ),
                  IconButton(
                    onPressed: () {},
                    icon: Icon(
                      Icons.edit,
                      color: Colors.blue,
                    ),
                  ),
                  IconButton(
                    onPressed: () {},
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
    );
  }
}