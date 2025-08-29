import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo/helper/Dialog.helper.dart';
import 'package:todo/model/tarefa.model.dart';
import 'package:todo/viewmodel/crud.viewmodel.dart';

class TaskForm extends StatefulWidget {
  final Tarefa? editTask;
  const TaskForm({super.key, this.editTask});

  @override
  State<TaskForm> createState() => _TaskFormState();
}

class _TaskFormState extends State<TaskForm> {
  Tarefa task = Tarefa();
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _tituloController = TextEditingController();
  final TextEditingController _descController = TextEditingController();
  String selectedPriority = "Média";
  final List<String> priorityOptions = ["Alta", "Média", "Baixa"];

  @override
  void initState() {
    super.initState();
    setTask();
  }

  void setTask() {
    if (widget.editTask != null) {
      task = widget.editTask!;
      _tituloController.text = task.tarefa;
      _descController.text = task.description ?? '';
      selectedPriority = task.prioridade;
    }
  }

  @override
  void dispose() {
    _tituloController.dispose();
    _descController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final crud = Provider.of<Crud>(context);
    selectedPriority = task.prioridade;
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "T A R E F A",
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Colors.blue[900],
        foregroundColor: Colors.white,
      ),
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: "Titulo: *",
                    ),
                    controller: _tituloController,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Por favor, insira um título';
                      }
                      return null;
                    },
                    onSaved: (titulo) {
                      task.tarefa = titulo!;
                    },
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: "Descrição ",
                    ),
                    controller: _descController,
                    maxLines: 5,
                    maxLength: 100,
                    onSaved: (newValue) {
                      task.description = newValue ?? '';
                    },
                  ),
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12), // Espaçamento interno
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.blue, width: 2), // Borda
                      borderRadius:
                          BorderRadius.circular(8), // Cantos arredondados
                    ),
                    child: DropdownButton<String>(
                      value: selectedPriority,
                      isExpanded: true, // Faz o dropdown ocupar a largura total
                      underline:
                          const SizedBox(), // Remove a linha de sublinhado padrão
                      items: priorityOptions.map((String priority) {
                        return DropdownMenuItem<String>(
                          value: priority,
                          child: Text(priority),
                        );
                      }).toList(),
                      onChanged: (String? newValue) {
                        setState(() {
                          selectedPriority = newValue!;
                        });
                        task.prioridade = newValue.toString();
                      },
                    ),
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.maxFinite,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue[900],
                      ),
                      onPressed: () async {
                        if (_formKey.currentState?.validate() ?? false) {
                          _formKey.currentState?.save();
                          // Retorna a tarefa salva
                        }
                        crud.addTask(task);
                        await DialogHelper().dialogInformation(context);
                        Navigator.of(context).popUntil(
                          (route) => route.isFirst,
                        );
                      },
                      child: Text(
                        task.id > 0 ? "Atualizar Tarefa" : "Salvar Tarefa",
                        style: const TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
