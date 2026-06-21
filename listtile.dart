import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:responsive/models/task_model.dart';
import 'package:responsive/provider/themeprovider.dart';
import 'package:responsive/screens/todoscreen.dart';
import 'package:responsive/provider/todoprovider.dart';

class Tasktile extends StatelessWidget {
  const Tasktile({
    super.key,
    required this.Task,
    required this.onDelete,
    required this.edittask,
    required this.ontoggle,
  });
  final task Task;
  final VoidCallback onDelete;
  final VoidCallback edittask;
  final VoidCallback ontoggle;

  @override
  Widget build(BuildContext context) {
    final theme = context.watch<themeprovider>();
    return ListTile(
      leading: Checkbox(value: Task.iscompleted, onChanged: (_) => ontoggle()),
      title: Text(
        Task.title,
        style: TextStyle(
          decoration: Task.iscompleted
              ? TextDecoration.lineThrough
              : TextDecoration.none,
          color: theme.isdark ? Colors.white : Colors.black,
        ),
      ),
      subtitle: Text(
        '${Task.createat.day}/${Task.createat.month}/${Task.createat.year} '
        '${Task.createat.hour}:${Task.createat.minute}',
        style: TextStyle(color: theme.isdark ? Colors.white : Colors.black),
      ),

      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            onPressed: edittask,
            icon: Icon(
              Icons.edit,
              color: theme.isdark ? Colors.white : Colors.black,
            ),
          ),
          IconButton(
            onPressed: onDelete,
            icon: Icon(
              Icons.delete,
              color: theme.isdark ? Colors.white : Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}
