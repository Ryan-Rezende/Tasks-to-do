import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo/helper/DB.helper.dart';
import 'package:todo/view/homepage.view.dart';
import 'package:todo/viewmodel/crud.viewmodel.dart';

void main() async {
  runApp(MultiProvider(providers: [
    Provider<Crud>(
      create: (context) => Crud(),
    ),
  ], child: const MainApp()));
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  @override
  void initState() {
    super.initState();
    _initializeDatabase();
  }

  void _initializeDatabase() async {
    await DatabaseHelper.instance.database;
    print('Banco de Dados Inicializado com sucesso!');
  }

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}
