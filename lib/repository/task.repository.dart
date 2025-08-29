import 'package:todo/helper/DB.helper.dart';
import 'package:todo/model/tarefa.model.dart';

class TaskReposity {
  Future<List<Tarefa>> readTasks() async {
    final db = await DatabaseHelper.instance.database;

    final List<Map<String, dynamic>> maps = await db.query('tasks');

    return List.generate(maps.length, (i) {
      return Tarefa.fromMap(maps[i]);
    });
  }

  // Future<bool> updateTask(Tarefa task) async {
  //   final db = await DatabaseHelper.instance.database;
  //   try {
  //     var request = await db.rawUpdate(
  //         "UPDATE Test SET name = ?, description = ? WHERE id = ?",
  //         [task.tarefa, task.description, task.id]);
  //     if (request > 0) {
  //       return true;
  //     }
  //     return false;
  //   } catch (e) {
  //     return false;
  //   }
  // }

  Future<bool> updateCheck(int id, isCheck) async {
    final db = await DatabaseHelper.instance.database;
    try {
      var request = await db.rawUpdate(
          "UPDATE tasks SET is_check = ? WHERE id = ?", [isCheck, id]);
      if (request > 0) {
        return true;
      }
      return false;
    } catch (e) {
      return false;
    }
  }

  Future<bool> updateTask(Tarefa task) async {
    final db = await DatabaseHelper.instance.database;
    try {
      var request = await db.rawUpdate(
          "UPDATE tasks SET name = ?, description = ?, prioridade = ?  WHERE id = ?",
          [task.tarefa, task.description, task.prioridade, task.id]);
      if (request > 0) {
        return true;
      }
      return false;
    } catch (e) {
      return false;
    }
  }

  Future<bool> removeTask(int id) async {
    final db = await DatabaseHelper.instance.database;

    try {
      var request = await db.rawDelete('DELETE FROM tasks WHERE id = ?', [id]);
      if (request == 1) {
        return true;
      }
      return false;
    } catch (e) {
      return false;
    }
  }

  Future<bool> insertTask(Tarefa task) async {
    final db = await DatabaseHelper.instance.database;

    var data = task.toMap();

    try {
      var insertId = await db.insert('tasks', data);
      if (insertId > 0) {
        return true;
      } else {
        return false;
      }
    } catch (e) {
      return false;
    }
  }
}
