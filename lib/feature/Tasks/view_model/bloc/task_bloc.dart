import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../data/model/Task.dart';
import '../../data/repo/task_repo.dart';
import '../../data/model/Priority.dart';

part 'task_event.dart';
part 'task_state.dart';

class TaskBloc extends Bloc<TaskEvent, TaskState> {
  final TaskRepo _repo;
  TaskBloc(this._repo) : super(TaskLoaded([])) {
    on<TaskLoad>((event, emit) {
      try {
        emit(TaskLoading());
        final List<Task> tasks = _repo.getTasks();
        for (var t in tasks) {
          print(t.id);
        }
        emit(TaskLoaded(tasks));
      } catch (e) {
        emit(TaskError(e.toString()));
      }
    });
    on<TaskAdd>((event, emit) async {
      try {
        final task = Task(
          title: event.title,
          dateTime: event.dateTime,
          isComplete: false,
          priority: event.priority,
          description: event.description,
        );
        await _repo.addTask(task);
        add(TaskLoad());
      } catch (e) {
        emit(TaskError(e.toString()));
      }
    });
    on<TaskToggle>((event, emit) async {
      try {
        final task = _repo.getTaskById(event.id);
        await _repo.updateTask(task!);
        add(TaskLoad());
      } catch (e) {
        emit(TaskError(e.toString()));
      }
    });
    on<TaskDelete>((event, emit) async {
      try {
        await _repo.deleteTask(event.id);
        add(TaskLoad());
      } catch (e) {
        emit(TaskError(e.toString()));
      }
    });
  }
}
