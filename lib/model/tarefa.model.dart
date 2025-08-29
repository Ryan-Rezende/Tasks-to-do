class Tarefa {
  int id;
  String tarefa;
  bool isCheck;
  String description;
  String prioridade;

  Tarefa({
    this.id = 0,
    this.tarefa = '',
    this.isCheck = false,
    this.description = '',
    this.prioridade = 'Média',
  });

  static Tarefa fromMap(Map<String, dynamic> json) {
    return Tarefa(
        id: json['id'],
        tarefa: json['name'],
        isCheck: json['is_check'] == 1, // Convertendo int para bool
        description: json['description'],
        prioridade: json['prioridade']);
  }

  // Método para converter uma instância de Tarefa em um Map
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': tarefa,
      'is_check': isCheck ? 1 : 0, // Armazenando bool como int
      'description': description,
      'prioridade': prioridade,
    };
  }
}
