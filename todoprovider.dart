import 'package:flutter/material.dart';
import 'package:responsive/models/task_model.dart';
import 'package:responsive/widgets/listtile.dart';

class Todoprovider extends ChangeNotifier {
  List<task> _todos = [];
  List<task> get todo => _todos;
  List<task> get filteredtask {
    if (searchquery.isEmpty) {
      return todo;
    }
    return todo.where((task) {
      return task.title.toLowerCase().contains(searchquery.toLowerCase());
    }).toList();
  }

  void addtask(String title) {
    _todos.add(task(title: title));
    notifyListeners();
  }

  void deletetasks(int index) {
    _todos.removeAt(index);
    notifyListeners();
  }

  int get completetask {
    return _todos.where((task) => task.iscompleted).length;
  }

  int get pendingtassk {
    return totalTask - completetask;
  }

  int get totalTask {
    return _todos.length;
  }

  void editasks(int index, String newtitle) {
    _todos[index].title = newtitle;
    notifyListeners();
  }

  void toggletask(int index) {
    _todos[index].iscompleted = !_todos[index].iscompleted;
    notifyListeners();
  }

  String searchquery = '';
  String get search => searchquery;
  void searchQuery(String query) {
    searchquery = query;
    notifyListeners();
  }
}
