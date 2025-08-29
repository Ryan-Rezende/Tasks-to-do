import 'package:todo/model/tarefa.model.dart';
import 'package:todo/repository/task.repository.dart';

abstract class TaskStrategy {
  void execute(Tarefa task);
}

class InsertTaskStrategy implements TaskStrategy {
  @override
  void execute(Tarefa task) {
    task.id = DateTime.now().millisecondsSinceEpoch;
    TaskReposity().insertTask(task);
  }
}

class UpdateTaskStrategy implements TaskStrategy {
  @override
  void execute(Tarefa task) {
    TaskReposity().updateTask(task);
  }
}

class TaskContext {
  TaskStrategy? _strategy;

  void setStrategy(TaskStrategy strategy) {
    _strategy = strategy;
  }

  void executeStrategy(Tarefa task) {
    _strategy?.execute(task);
  }
}
