import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo/helper/Dialog.helper.dart';
import 'package:todo/model/tarefa.model.dart';
import 'package:todo/view/taskForm.view.dart';
import 'package:todo/viewmodel/crud.viewmodel.dart';

class TaskDetailView extends StatelessWidget {
  final Tarefa task;

  const TaskDetailView({super.key, required this.task});

  @override
  Widget build(BuildContext context) {
    final crud = Provider.of<Crud>(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Detalhes da Tarefa",
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Colors.blue[900],
        foregroundColor: Colors.white,
      ),
      backgroundColor: Colors.blue[50],
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Título",
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey,
              ),
            ),
            Text(
              task.tarefa,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              "Descrição",
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey,
              ),
            ),
            Text(
              task.description,
              style: const TextStyle(
                fontSize: 16,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              "Prioridade",
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey,
              ),
            ),
            Text(
              task.prioridade,
              style: const TextStyle(
                fontSize: 16,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.maxFinite,
              child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue[800]),
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => TaskForm(editTask: task),
                      ),
                    );
                  },
                  child: const Text(
                    "Editar Tarefa",
                    style: TextStyle(color: Colors.white),
                  )),
            ),
            const SizedBox(height: 5),
            SizedBox(
              width: double.maxFinite,
              child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red[800]),
                  onPressed: () async {
                    var toDelete = await DialogHelper().dialogDelete(context);
                    if (toDelete) {
                      crud.removeTask(task.id);
                      Navigator.pop(context);
                    }
                  },
                  child: const Text(
                    "Excluir Tarefa",
                    style: TextStyle(color: Colors.white),
                  )),
            )
          ],
        ),
      ),
    );
  }
}
