import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:path/path.dart';
import 'package:provider/provider.dart';
import 'package:todo/helper/DB.helper.dart';
import 'package:todo/helper/Dialog.helper.dart';
import 'package:todo/view/taskForm.view.dart';
import 'package:todo/viewmodel/crud.viewmodel.dart';
import 'package:todo/widgets/card.widget.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  var crud = Crud();
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
  }

  void readList() async {
    setLoading();
    await crud.readTask();
    setLoading();
  }

  void setLoading() {
    setState(() {
      _isLoading = !_isLoading;
    });
  }

  @override
  Widget build(BuildContext context) {
    final crud = Provider.of<Crud>(context);
    crud.readTask();
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Tasks To Do",
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Colors.blue[900],
      ),
      backgroundColor: Colors.white,
      body: _isLoading
          ? const Center(child: Text("Carregando..."))
          : Column(
              children: [
                Expanded(
                  flex: 2,
                  child: Observer(
                    builder: (context) {
                      return crud.tarefas.isEmpty
                          ? const Center(
                              child: Text("Nenhuma tarefa adicionada"),
                            )
                          : ListView.builder(
                              itemCount: crud.tarefas.length,
                              itemBuilder: (context, index) {
                                var todo = crud.tarefas[index];
                                return Slidable(
                                  startActionPane: ActionPane(
                                    motion: const StretchMotion(),
                                    children: [
                                      SlidableAction(
                                        onPressed: (_) async {
                                          var toDelete = await DialogHelper()
                                              .dialogDelete(context);
                                          if (toDelete) {
                                            crud.removeTask(todo.id);
                                          }
                                        },
                                        icon: Icons.delete,
                                        label: 'Excluir',
                                        backgroundColor: Colors.red,
                                      ),
                                    ],
                                  ),
                                  child: GestureDetector(
                                    onDoubleTap: () {},
                                    child: CardToDoWidget(
                                      task: todo,
                                    ),
                                  ),
                                );
                              },
                            );
                    },
                  ),
                ),
                const SizedBox(height: 10),
              ],
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          var newTask = await Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => const TaskForm(),
            ),
          );
          if (newTask != null) {
            crud.addTask(newTask); // Usa o método para adicionar a nova tarefa
          }
        },
        backgroundColor: Colors.blue[800],
        child: const Icon(
          Icons.add,
          color: Colors.white,
        ),
      ),
    );
  }
}
