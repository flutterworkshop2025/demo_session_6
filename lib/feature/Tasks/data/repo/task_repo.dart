import 'package:hive_flutter/hive_flutter.dart';

import '../model/Task.dart';

class TaskRepo {
  final Box<Task> _box;
  const TaskRepo(this._box);

  List<Task> getTasks() => _box.values.toList();

  Task? getTaskById(int id) => _box.getAt(id);

  Future<void> addTask(Task task) async {
    await _box.put(task.id, task);
  }

  Future<void> updateTask(Task task) async {
    task.isComplete = !task.isComplete;
    await addTask(task);
  }

  Future<void> deleteTask(int id) async => await _box.deleteAt(id);
}
