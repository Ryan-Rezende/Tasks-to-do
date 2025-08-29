import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo/model/tarefa.model.dart';
import 'package:todo/view/taskDetail.view.dart';
import 'package:todo/view/taskForm.view.dart';
import 'package:todo/viewmodel/crud.viewmodel.dart';

class CardToDoWidget extends StatefulWidget {
  final Tarefa task;
  const CardToDoWidget({super.key, required this.task});

  @override
  State<CardToDoWidget> createState() => _CardToDoWidgetState();
}

class _CardToDoWidgetState extends State<CardToDoWidget> {
  @override
  Widget build(BuildContext context) {
    final crud = Provider.of<Crud>(context);
    Tarefa task = widget.task;
    bool check = task.isCheck;
    return Padding(
        padding: const EdgeInsets.only(
          right: 4,
          left: 4,
          top: 2,
        ),
        child: Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(
                10.0), // Ajuste o valor conforme necessário
          ),
          elevation: 4, // Ajuste a elevação se necessário
          child: Container(
            decoration: BoxDecoration(
              color: task.isCheck ? Colors.blue : Colors.blue[100],
              borderRadius: BorderRadius.circular(10.0), // Mesma borda do Card
            ),
            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: Row(
                children: [
                  Expanded(
                    flex: 3,
                    child: InkWell(
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => TaskDetailView(task: task),
                          ),
                        );
                      },
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Text(
                            task.tarefa,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 1,
                    child: Container(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: IconButton(
                                onPressed: () async {
                                  var newTask =
                                      await Navigator.of(context).push(
                                    MaterialPageRoute(
                                      builder: (context) => TaskForm(
                                        editTask: task,
                                      ),
                                    ),
                                  );
                                  if (newTask != null) {
                                    crud.addTask(
                                        newTask); // Usa o método para adicionar a nova tarefa
                                  }
                                },
                                icon: const Icon(Icons.edit)),
                          ),
                          Expanded(
                              child: Checkbox(
                                  value: task.isCheck,
                                  onChanged: (_) {
                                    setState(() {
                                      task.isCheck = !task.isCheck;
                                    });
                                    crud.updateCheck(task);
                                  })),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ));
  }
}
