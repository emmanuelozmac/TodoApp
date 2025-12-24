import 'package:flutter/material.dart';
import 'package:new_todo_app/data/data.dart';
import 'package:new_todo_app/providers/task/task_providers.dart';
import 'package:new_todo_app/utils/utils.dart';
import 'package:new_todo_app/widgets/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class DisplayListOfTask extends ConsumerWidget {
  const DisplayListOfTask({
    super.key,
    required this.tasks,
    this.isCompletedTasks = false,
  });

  final List<Task> tasks;
  final bool isCompletedTasks;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final deviceSize = context.deviceSize;
    final height =
        isCompletedTasks ? deviceSize.height * 0.25 : deviceSize.height * 0.3;
    final emptyTextMessage =
        isCompletedTasks
            ? 'There is no completed task yet'
            : 'There is no task todo!';

    return CommonContainer(
      height: height,
      child:
          tasks.isEmpty
              ? Center(
                child: Text(
                  emptyTextMessage,
                  style: context.textTheme.headlineSmall,
                ),
              )
              : ListView.separated(
                shrinkWrap: true,
                itemCount: tasks.length,
                padding: EdgeInsets.zero,
                itemBuilder: (context, index) {
                  final task = tasks[index];

                  return InkWell(
                    onLongPress: () {
                      AppAlerts.showAlertDeleteDialog(
                        context: context,
                        ref: ref,
                        task: task,
                      );
                    },
                    onTap: () async {
                      showModalBottomSheet(
                        context: context,
                        builder: (Context) {
                          return TaskDetails(task: task);
                        },
                      );
                    },
                    child: TaskTile(
                      task: task,
                      onCompleted: (value) async {
                        await ref
                            .read(tasksProvider.notifier)
                            .updateTask(task)
                            .then((value) {
                              AppAlerts.displaySnackbar(
                                context,
                                task.isCompleted
                                    ? 'Task incomplete'
                                    : 'Task Completed',
                              );
                            });
                      },
                    ),
                  );
                },
                separatorBuilder: (BuildContext context, int index) {
                  return Divider(thickness: 1.5);
                },
              ),
    );
  }
}
