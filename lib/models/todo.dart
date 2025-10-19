class ToDo {
  String? id;
  String? title; 
  bool isDone;

  ToDo({
    required this.id,
    required this.title,
    this.isDone = false,
  });

  static List<ToDo> todoList() {
    return [
      ToDo(id: '01', title: 'Buy Groceries', isDone: true),
      ToDo(id: '02', title: 'Go to School', isDone: false),
      ToDo(id: '03', title: 'Workout', isDone: false),
      ToDo(id: '04', title: 'lunch', isDone: false),
    ];
  }
}