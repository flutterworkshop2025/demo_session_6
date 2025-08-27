import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../data/model/Task.dart';
import '../../../../view_model/bloc/task_bloc.dart';
import 'task_tile.dart';

class TasksList extends StatelessWidget {
  const TasksList({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Tasks",
            style: TextStyle(
              color: Colors.black,
              fontSize: 30,
              fontWeight: FontWeight.w600,
            ),
          ),

          Expanded(
            child: BlocBuilder<TaskBloc, TaskState>(
              builder: (context, state) {
                if (state is TaskLoading) {
                  return CircularProgressIndicator();
                } else if (state is TaskLoaded) {
                  return state.tasks.isEmpty
                      ? Center(
                        child: Text(
                          "No Tasks, start adding",
                          style: TextStyle(fontSize: 40),
                          textAlign: TextAlign.center,
                        ),
                      )
                      : ListView.builder(
                        itemCount: state.tasks.length,
                        itemBuilder: (context, index) {
                          return TaskTile(task: state.tasks[index]);
                        },
                      );
                } else if (state is TaskError) {
                  return Center(
                    child: Text(
                      state.errorMsg,
                      style: TextStyle(fontSize: 40, color: Colors.red),
                      textAlign: TextAlign.center,
                    ),
                  );
                } else {
                  return SizedBox();
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
