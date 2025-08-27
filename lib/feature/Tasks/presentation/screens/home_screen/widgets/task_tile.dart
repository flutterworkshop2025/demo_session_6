import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../../../../../core/app_colors.dart';
import '../../../../data/model/Task.dart';
import '../../../../view_model/bloc/task_bloc.dart';

class TaskTile extends StatelessWidget {
  Task task;
  TaskTile({super.key, required this.task});

  @override
  Widget build(BuildContext context) {
    double w = MediaQuery.of(context).size.width;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 5),
      child: Row(
        children: [
          Container(
            width: w * 0.13,
            height: w * 0.13,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color:
                  task.priority.title == "High"
                      ? AppColors.highPriorityColor
                      : task.priority.title == "Low"
                      ? AppColors.lowPriorityColor
                      : AppColors.midPriorityColor,
              boxShadow: [
                BoxShadow(
                  color: AppColors.lightGrey,
                  blurRadius: 5,
                  offset: Offset(1, 2),
                ),
              ],
            ),

            child: Center(
              child: Text(
                DateFormat("hh:mm a").format(task.dateTime),
                style: TextStyle(fontSize: 10, color: Colors.white),
              ),
            ),
          ),

          SizedBox(width: 10),
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color:
                    task.priority.title == "High"
                        ? AppColors.highPriorityColor
                        : task.priority.title == "Low"
                        ? AppColors.lowPriorityColor
                        : AppColors.midPriorityColor,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.lightGrey,
                    blurRadius: 5,
                    offset: Offset(1, 2),
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Align(
                            alignment: Alignment.topRight,
                            child: Text(
                              DateFormat("E, d-MM-yy").format(task.dateTime),
                              style: TextStyle(
                                color: AppColors.light,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    task.title,
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  SizedBox(height: 5),
                                  SizedBox(
                                    width: w * 0.48,
                                    child: Text(
                                      task.description,
                                      // softWrap: true,
                                      // overflow: TextOverflow.visible,
                                      style: TextStyle(
                                        color: AppColors.light,
                                        fontSize: 10,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Row(
                                children: [
                                  Checkbox(
                                    value: task.isComplete,
                                    activeColor: Colors.black,
                                    onChanged: (value) {
                                      context.read<TaskBloc>().add(
                                        TaskToggle(task.id),
                                      );
                                    },
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      context.read<TaskBloc>().add(
                                        TaskDelete(task.id),
                                      ) ;
                                    },
                                    child: const Icon(
                                      Icons.delete,
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
