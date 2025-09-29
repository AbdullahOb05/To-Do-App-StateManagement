import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:to_do_stm/controller/task_cubit.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final TextEditingController con = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text("To-Do List", style: TextStyle(fontWeight: FontWeight.bold),),
        centerTitle: true,
        backgroundColor: Colors.blueGrey.shade700,
        elevation: 4,
      ),
      body: BlocProvider(
        create: (context) =>TaskCubit(),
        child: BlocBuilder<TaskCubit,TaskState>(
          builder: (context,state) {
            return Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children:[
                  Card(
                    elevation: 3,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 4),
                      child: Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: con,
                              decoration: const InputDecoration(
                                border: InputBorder.none,
                                hintText: "Add a new task...",
                                hintStyle: TextStyle(color: Colors.grey),
                              ),
                            ),
                          ),
                          IconButton(
                            onPressed: () {
                              if (con.text.isEmpty) return;
                              context.read<TaskCubit>().addTask(con.text);
                              con.clear();
                            },
                            icon: const Icon(Icons.add_circle, color: Colors.blueGrey, size: 30),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Divider(),
                  const SizedBox(height: 12),
                  Expanded(
                    child: state.taskList.isEmpty ? const Center(
                      child: Text("No tasks yet, add one", style: TextStyle(fontSize: 16, color: Colors.grey),),
                    ) : ListView.builder(
                      itemCount: state.taskList.length,
                      itemBuilder: (context,indx) {
                        final task = state.taskList[indx];
                        return Card(
                          margin: const EdgeInsets.symmetric(vertical: 6,horizontal: 2),
                          elevation: 2,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                          child: ListTile(
                            leading: Checkbox(
                              value: task.isCompleted,
                              activeColor: Colors.blueGrey,
                              onChanged: (value) {
                                context.read<TaskCubit>().checkTask(task.id);
                                },
                            ),
                            title: Text(
                              task.title,
                              style: TextStyle(
                                fontSize: 16,
                                decoration: task.isCompleted ? TextDecoration.lineThrough : TextDecoration.none,
                              ),
                            ),
                            trailing: IconButton(
                              icon: const Icon(Icons.delete, color: Colors.redAccent),
                              onPressed: () {
                                context.read<TaskCubit>().removeTask(task.id);
                              },
                            ),
                          ),
                        );
                      },
                    ),
                  )
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
