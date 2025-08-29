import 'package:flutter/material.dart';
import 'package:todo/model/tarefa.model.dart';

class DialogHelper {
  Future dialogDelete(BuildContext context) async {
    return showDialog(
        barrierDismissible: false,
        context: context,
        builder: (context) {
          return AlertDialog(
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop(false);
                },
                child: const Text("Cancelar"),
              ),
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop(true);
                },
                child: const Text("Excluir"),
              )
            ],
            content: const Text("Deseja realmente excluir?"),
            title: const Text("Tasks To Do"),
          );
        });
  }

  Future dialogInformation(BuildContext context) async {
    return showDialog(
        barrierDismissible: false,
        context: context,
        builder: (context) {
          return AlertDialog(
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop(false);
                },
                child: const Text("Fechar"),
              ),
            ],
            content: const Text("Tarefa inserida com sucesso!"),
            title: const Text("Tasks To Do"),
          );
        });
  }
}
