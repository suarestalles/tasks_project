class TaskModel {

  int? id;
  String? description;
  DateTime? scheduleDate;
  bool? executed;

  TaskModel({
    this.id,
    this.description,
    this.scheduleDate,
    this.executed,
  });

}