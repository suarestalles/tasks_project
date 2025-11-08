import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:minicurso_secomp_2025/task/pages/task_list.dart';
// ignore: depend_on_referenced_packages
import 'package:intl/date_symbol_data_local.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('pt_BR', null);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      locale: Locale('pt','BR'),
      debugShowCheckedModeBanner: false,
      title: 'Agenda de Tarefas',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.white),
      ),
      home: Material(
        color: Colors.white,
        child: TaskList(),
      ),
    );
  }
}
