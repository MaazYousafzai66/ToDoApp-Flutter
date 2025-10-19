import 'package:firstproject/constants/colors.dart';
import 'package:firstproject/models/todo.dart';
import 'package:flutter/material.dart';

class TodoItem extends StatelessWidget {
  final ToDo todo;
  final onTodoChanged;
  final onDeleteItem;

  const TodoItem({super.key, required this.todo, required this.onDeleteItem, required this.onTodoChanged});
  
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 10),
      child: ListTile(
        onTap: () {
          onTodoChanged(todo);
        },
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(17)),
        tileColor: Colors.white,
        leading: Icon( todo.isDone! ? Icons.check_box : Icons.check_box_outline_blank, color: tdBlue),
        contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 5),
        title: Text(
          todo.title!,
          style: TextStyle(
            color: tdBlack,
            fontSize: 16,
            decoration: todo.isDone! ? TextDecoration.lineThrough : TextDecoration.none,
          ),
        ),
        trailing: Container(
          padding: EdgeInsets.all(0),
          margin: EdgeInsets.symmetric(vertical: 12),
          height: 35,
          width: 35,
          decoration: BoxDecoration(
            color: tdRed,
            borderRadius: BorderRadius.circular(5),
          ),
          child: IconButton(
            icon: Icon(Icons.delete),
            color: Colors.white,
            iconSize: 18,
            onPressed: () {
             onDeleteItem(todo.id);
            },
          ),
        ),
      ),
    );
  }
}
