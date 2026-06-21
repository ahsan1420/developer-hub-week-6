import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:responsive/models/task_model.dart';
import 'package:responsive/provider/themeprovider.dart';
import 'package:responsive/provider/todoprovider.dart';
import 'package:responsive/widgets/listtile.dart';

class Todoscreen extends StatefulWidget {
  const Todoscreen({super.key});

  @override
  State<Todoscreen> createState() => _TodoscreenState();
}

class _TodoscreenState extends State<Todoscreen> {
  final TextEditingController taskController = TextEditingController();
  final TextEditingController editingController = TextEditingController();
  final TextEditingController searchController = TextEditingController();
  DateTime? selectedDate;

  void editDialog(BuildContext context, int index, String currentTask) {
    editingController.text = currentTask;

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Edit Task'),
          content: TextField(
            controller: editingController,
            decoration: InputDecoration(
              hintText: 'Edit Your Task',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                if (editingController.text.trim().isEmpty) return;

                context.read<Todoprovider>().editasks(
                  index,
                  editingController.text.trim(),
                );

                editingController.clear();
                Navigator.pop(context);
              },
              child: const Text('Update'),
            ),
          ],
        );
      },
    );
  }

  void dialogBox(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Add Task'),
          content: TextField(
            controller: taskController,
            decoration: InputDecoration(
              hintText: 'Add Task',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text('Cancel'),
            ),

            ElevatedButton(
              onPressed: () {
                if (taskController.text.trim().isEmpty) return;

                context.read<Todoprovider>().addtask(
                  taskController.text.trim(),
                );

                taskController.clear();
                Navigator.pop(context);
              },
              child: const Text('Done'),
            ),
          ],
        );
      },
    );
  }

  @override
  void dispose() {
    taskController.dispose();
    editingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.watch<themeprovider>();

    return Scaffold(
      backgroundColor: theme.isdark ? Colors.black : Colors.white,
      appBar: AppBar(
        title: const Text(
          'Todo List',
          style: TextStyle(
            fontSize: 20,
            color: Colors.cyan,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              context.read<themeprovider>().changetheme();
            },
            icon: Icon(Icons.change_circle),
          ),
        ],
      ),
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(),
        child: Consumer<Todoprovider>(
          builder: (context, value, child) {
            if (value.todo.isEmpty) {
              return Center(
                child: Text(
                  'No Tasks Yet',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: theme.isdark ? Colors.white : Colors.black,
                  ),
                ),
              );
            }
            return Column(
              children: [
                SizedBox(height: 20),
                SizedBox(width: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Total task${value.todo.length}',
                      style: TextStyle(
                        color: theme.isdark ? Colors.white : Colors.black,
                      ),
                    ),

                    SizedBox(width: 10),
                    Text(
                      'Completed task:${value.completetask}',
                      style: TextStyle(
                        color: theme.isdark ? Colors.white : Colors.black,
                      ),
                    ),

                    SizedBox(width: 10),

                    Text(
                      'pending task:${value.pendingtassk}',
                      style: TextStyle(
                        color: theme.isdark ? Colors.white : Colors.black,
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),

                  child: TextField(
                    controller: searchController,
                    cursorColor: theme.isdark ? Colors.white : Colors.black,
                    style: TextStyle(
                      color: theme.isdark ? Colors.white : Colors.black,
                    ),
                    onChanged: (value) {
                      context.read<Todoprovider>().searchQuery(value);
                    },
                    decoration: InputDecoration(
                      fillColor: theme.isdark ? Colors.white : Colors.black,
                      hint: Text(
                        'Seearch task',
                        style: TextStyle(
                          color: theme.isdark ? Colors.white : Colors.black,
                        ),
                      ),
                      prefixIcon: Icon(
                        Icons.search,
                        color: theme.isdark ? Colors.white : Colors.black,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: value.filteredtask.length,
                    itemBuilder: (context, index) {
                      return Column(
                        children: [
                          Tasktile(
                            Task: value.filteredtask[index],

                            onDelete: () {
                              context.read<Todoprovider>().deletetasks(index);
                            },
                            edittask: () {
                              editDialog(
                                context,
                                index,
                                value.todo[index].title,
                              );
                            },
                            ontoggle: () {
                              context.read<Todoprovider>().toggletask(index);
                            },
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ],
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          dialogBox(context);
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
