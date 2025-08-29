import 'package:mobx/mobx.dart';
import 'package:todo/helper/Strategy.helper.dart';
import 'package:todo/model/tarefa.model.dart';
import 'package:todo/repository/task.repository.dart';

part 'crud.viewmodel.g.dart';

class Crud = _Crud with _$Crud;

abstract class _Crud with Store {
  @observable
  ObservableList<Tarefa> tarefas = ObservableList<Tarefa>();

  @action
  void addTask(Tarefa task) {
    TaskContext taskContext = TaskContext();

    // Definir a estratégia com base no estado da tarefa (se possui um id ou não)
    if (task.id != 0) {
      taskContext.setStrategy(UpdateTaskStrategy());
    } else {
      taskContext.setStrategy(InsertTaskStrategy());
    }

    // Executa a estratégia apropriada
    taskContext.executeStrategy(task);
    readTask();
  }

  @action
  Future<void> readTask() async {
    var list = await TaskReposity().readTasks();
    tarefas = ObservableList<Tarefa>.of(list);
  }

  @action
  void removeTask(int index) {
    TaskReposity().removeTask(index);
    readTask();
  }

  @action
  Future<void> updateCheck(Tarefa task) async {
    int check = 0;
    if (task.isCheck) {
      check = 1;
    } else {
      check = 0;
    }
    await TaskReposity().updateCheck(task.id, check);
  }

  @action
  void updateTask(Tarefa task) {
    var res = TaskReposity().updateTask(task);
    readTask();
  }
}
