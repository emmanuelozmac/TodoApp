import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:new_todo_app/data/data.dart';
import 'package:new_todo_app/utils/utils.dart';
import 'package:new_todo_app/widgets/widgets.dart';

class TaskDetails extends StatelessWidget {
  const TaskDetails({super.key, required this.task});
  final Task task;

  @override
  Widget build(BuildContext context) {
    final style = context.textTheme;
    return SizedBox(
      width: double.infinity,
      child: Padding(
        padding: const EdgeInsets.only(top: 10.0),
        child: Column(
          children: [
            CircleContainer(
              color: task.category.color,
              child: Icon(task.category.icon),
            ),
            Gap(16),
            Text(
              task.title,
              style: style.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
            Text(task.date, style: style.titleMedium),
            const Gap(10),
            Visibility(
              visible: !task.isCompleted,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Task to be completed on ${task.date}'),
                  Icon(Icons.check_box, color: task.category.color),
                ],
              ),
            ),
            Gap(10),
            Padding(
              padding: const EdgeInsets.only(left: 15, right: 15),
              child: Divider(thickness: 1.6, color: task.category.color),
            ),
            Gap(10),
            Text(
              task.note.isEmpty
                  ? 'There is no additional note for this task'
                  : task.note,
            ),
            Visibility(
              visible: task.isCompleted,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Task completed'),
                  Icon(Icons.check_box, color: Colors.green),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
