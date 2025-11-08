import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:minicurso_secomp_2025/task/controllers/task_form_controller.dart';
// ignore: depend_on_referenced_packages
import 'package:intl/intl.dart';
import 'package:minicurso_secomp_2025/task/repositories/task_repository.dart';

class TaskForm extends StatefulWidget {
  final int? taskId;
  const TaskForm({super.key, this.taskId});

  @override
  State<TaskForm> createState() => _TaskFormState();
}


class _TaskFormState extends State<TaskForm> {

  @override
  void initState() {
    Get.lazyPut(() => TaskFormController());
    if (widget.taskId != null) {
      Future.microtask(() {
        Get.find<TaskFormController>().show(widget.taskId!);
      });
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    Get.lazyPut(() => TaskFormController());
    Get.lazyPut(() => TaskRepository());
    return Scaffold(
      body: GetBuilder(
        init: Get.find<TaskFormController>(),
        builder: (controller) {
          return Padding(
            padding: EdgeInsets.all(8.0),
            child: Form(
              key: controller.formKey,
              child: Column(
                spacing: 8.0,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Identificador'),
                      TextFormField(
                        controller: controller.idController,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly
                        ],
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Descrição'),
                      TextFormField(
                        canRequestFocus: true,
                        controller: controller.descriptionController,
                      ),
                    ],
                  ),
                  IconButton(
                    onPressed: () async {
                      controller.dateSelected?.value = false;
                      controller.scheduleDate = await showDatePicker(
                        context: context,
                        firstDate: DateTime(2000, 01, 01),
                        lastDate: DateTime.now().add(Duration(days: 36500))
                      );
                      controller.scheduleDateController.text = DateFormat.yMMMMd('pt_BR').format(controller.scheduleDate ?? DateTime.now());
                      controller.dateSelected?.value = true;
                    },
                    icon: Obx(() => Text( controller.dateSelected?.value != true
                      ? 'Selecione a Data'
                      : DateFormat.yMMMd('pt_BR').format(controller.scheduleDate ?? DateTime.now())
                    )),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    spacing: 8.0,
                    children: [
                      Obx(
                        () => Checkbox(
                          value: controller.executed?.value,
                          onChanged: (value) => controller.executed?.value = value!,
                        ),
                      ),
                      Text('Tarefa Executada')
                    ],
                  ),
                  Expanded(child: Container()),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        onPressed: () => Get.back(),
                        color: Colors.red,
                        icon: Text('Cancelar')
                      ),
                      IconButton(
                        onPressed: () async {
                          widget.taskId == null
                            ? await controller.save()
                            : await controller.edit(widget.taskId!);
                        },
                        color: Colors.green,
                        icon: Text(
                          widget.taskId == null
                            ? 'Salvar'
                            : 'Editar'
                        )
                      ),
                    ],
                  )
                ],
              )
            ),
          );
        },
      ),
    );
  }
}