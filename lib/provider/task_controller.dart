import 'package:get/get.dart';
import '../db/task_db.dart';
import '../models/task.dart';

class TaskController extends GetxController {
  final tasks = <Task>[].obs;
  final isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadTasks();
  }

  Future<void> loadTasks() async {
    isLoading.value = true;
    final data = await TaskDB.instance.getAllTasks();
    tasks.assignAll(data);
    isLoading.value = false;
  }

  Future<void> addTask(String title) async {
    final newTask = Task(title: title.trim());
    final id = await TaskDB.instance.insertTask(newTask);
    tasks.insert(0, newTask.copyWith(id: id));
  }

  Future<void> deleteTask(int index) async {
    final id = tasks[index].id;
    if (id != null) {
      await TaskDB.instance.deleteTask(id);
    }
    tasks.removeAt(index);
  }

  Future<void> editTask(int index, String newTitle) async {
    final updated = tasks[index].copyWith(title: newTitle.trim());
    tasks[index] = updated;
    if (updated.id != null) {
      await TaskDB.instance.updateTask(updated);
    }
  }

  Future<void> toggleCompleted(int index) async {
    final updated = tasks[index].copyWith(isCompleted: !tasks[index].isCompleted);
    tasks[index] = updated;
    if (updated.id != null) {
      await TaskDB.instance.updateTask(updated);
    }
  }
}
