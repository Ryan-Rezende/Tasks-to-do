// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'crud.viewmodel.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$Crud on _Crud, Store {
  late final _$tarefasAtom = Atom(name: '_Crud.tarefas', context: context);

  @override
  ObservableList<Tarefa> get tarefas {
    _$tarefasAtom.reportRead();
    return super.tarefas;
  }

  @override
  set tarefas(ObservableList<Tarefa> value) {
    _$tarefasAtom.reportWrite(value, super.tarefas, () {
      super.tarefas = value;
    });
  }

  late final _$readTaskAsyncAction =
      AsyncAction('_Crud.readTask', context: context);

  @override
  Future<void> readTask() {
    return _$readTaskAsyncAction.run(() => super.readTask());
  }

  late final _$updateCheckAsyncAction =
      AsyncAction('_Crud.updateCheck', context: context);

  @override
  Future<void> updateCheck(Tarefa task) {
    return _$updateCheckAsyncAction.run(() => super.updateCheck(task));
  }

  late final _$_CrudActionController =
      ActionController(name: '_Crud', context: context);

  @override
  void addTask(Tarefa task) {
    final _$actionInfo =
        _$_CrudActionController.startAction(name: '_Crud.addTask');
    try {
      return super.addTask(task);
    } finally {
      _$_CrudActionController.endAction(_$actionInfo);
    }
  }

  @override
  void removeTask(int index) {
    final _$actionInfo =
        _$_CrudActionController.startAction(name: '_Crud.removeTask');
    try {
      return super.removeTask(index);
    } finally {
      _$_CrudActionController.endAction(_$actionInfo);
    }
  }

  @override
  void updateTask(Tarefa task) {
    final _$actionInfo =
        _$_CrudActionController.startAction(name: '_Crud.updateTask');
    try {
      return super.updateTask(task);
    } finally {
      _$_CrudActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
tarefas: ${tarefas}
    ''';
  }
}
