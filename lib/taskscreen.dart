import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'provider/task_controller.dart';

class Taskscreen extends StatefulWidget {
  const Taskscreen({super.key});

  @override
  State<Taskscreen> createState() => _TaskscreenState();
}

class _TaskscreenState extends State<Taskscreen> {
  final TaskController c = Get.find<TaskController>();

  final TextEditingController taskCo = TextEditingController();
  final TextEditingController editCo = TextEditingController();

  @override
  void dispose() {
    taskCo.dispose();
    editCo.dispose();
    super.dispose();
  }

  Future<void> addTask() async {
    final text = taskCo.text.trim();
    if (text.isEmpty) {
      Get.snackbar(
        "Error",
        "Task title cannot be empty",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.shade400,
        colorText: Colors.white,
        margin: const EdgeInsets.all(12),
      );
      return;
    }
    await c.addTask(text);
    taskCo.clear();
  }

  void openEditDialog(int index) {
    editCo.text = c.tasks[index].title;

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Edit Task"),
        content: TextField(
          controller: editCo,
          autofocus: true,
          decoration: InputDecoration(
            hintText: "New task title",
            filled: true,
            fillColor: Colors.grey.shade100,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.deepPurple,
              foregroundColor: Colors.white,
            ),
            onPressed: () async {
              final newText = editCo.text.trim();
              if (newText.isEmpty) return;
              await c.editTask(index, newText);
              Get.back();
            },
            child: const Text("Save"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(18),
      child: Column(
        children: [
          TextField(
            controller: taskCo,
            onSubmitted: (_) => addTask(),
            decoration: InputDecoration(
              labelText: "Add New Task",
              filled: true,
              fillColor: Colors.white,
              prefixIcon: const Icon(Icons.task_alt, color: Colors.deepPurple),
              suffixIcon: IconButton(
                icon: const Icon(Icons.add, color: Colors.deepPurple),
                onPressed: () => addTask(),
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 14),
          Expanded(
            child: Obx(() {
              if (c.isLoading.value) {
                return const Center(child: CircularProgressIndicator());
              }

              if (c.tasks.isEmpty) {
                return Center(
                  child: Text(
                    "No tasks yet. Add your first task ✅",
                    style: TextStyle(color: Colors.grey.shade600),
                  ),
                );
              }

              return ListView.builder(
                itemCount: c.tasks.length,
                itemBuilder: (context, index) {
                  final t = c.tasks[index];

                  return Card(
                    elevation: 2,
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: Colors.deepPurple.shade50,
                        child: Icon(
                          t.isCompleted ? Icons.check : Icons.circle_outlined,
                          color: Colors.deepPurple,
                        ),
                      ),
                      title: Text(
                        t.title,
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          decoration: t.isCompleted ? TextDecoration.lineThrough : null,
                        ),
                      ),
                      subtitle: Text(
                        t.isCompleted ? "Completed" : "In progress",
                        style: TextStyle(
                          color: t.isCompleted ? Colors.green.shade700 : Colors.grey.shade600,
                        ),
                      ),
                      onTap: () async => c.toggleCompleted(index),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            tooltip: "Edit",
                            icon: const Icon(Icons.edit, color: Colors.orange),
                            onPressed: () => openEditDialog(index),
                          ),
                          IconButton(
                            tooltip: "Delete",
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () async => c.deleteTask(index),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }
}
