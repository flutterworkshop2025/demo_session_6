import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../../core/app_colors.dart';
import '../../../../../data/model/Priority.dart';
import '../../../../../view_model/bloc/task_bloc.dart';
import 'add_task_formField.dart';
import 'date_time_widget.dart';
import 'priority_picker.dart';

class AddTaskDialog extends StatelessWidget {
  AddTaskDialog({
    super.key,
    required this.titleController,
    required this.descController,
    required this.selectedDateTime,
    required this.selectedPriority,
  });

  final titleController;
  final descController;
  DateTime? selectedDateTime;
  Priority? selectedPriority;

  void updateDateTime(DateTime d) {
    selectedDateTime = d;
  }

  void updatePriority(Priority p) {
    selectedPriority = p;
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(
        "Add Task",
        style: TextStyle(
          color: AppColors.mainColor,
          fontWeight: FontWeight.bold,
          fontSize: 25,
        ),
      ),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Form(
              child: Column(
                children: [
                  AddTaskFormField(controller: titleController, title: "Title"),
                  SizedBox(height: 10),
                  AddTaskFormField(
                    controller: descController,
                    title: "Description",
                  ),

                  DateTimeWidget(
                    selectedDateTime: selectedDateTime,
                    update: updateDateTime,
                  ),
                  const SizedBox(height: 12),

                  PriorityPicker(
                    selectedPriority: selectedPriority,
                    update: updatePriority,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text("Cancel", style: TextStyle(color: AppColors.mainColor)),
        ),
        TextButton(
          onPressed: () {
            if (titleController.text.trim().isNotEmpty ||
                selectedDateTime != null ||
                selectedPriority != null) {
              // handle add logic
              context.read<TaskBloc>().add(
                TaskAdd(
                  titleController.text.trim(),
                  descController.text.trim(),
                  selectedPriority!,
                  selectedDateTime!,
                ),
              );
              Navigator.pop(context);
            }
          },
          child: Text("Add", style: TextStyle(color: AppColors.mainColor)),
        ),
      ],
    );
  }
}
