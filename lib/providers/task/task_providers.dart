import 'package:flutter_riverpod/legacy.dart';
import 'package:new_todo_app/data/data.dart';
import 'package:new_todo_app/providers/providers.dart';

final tasksProvider = StateNotifierProvider<TaskNotifier, TaskState>((ref) {
  final repository = ref.watch(taskRepositoryProvider);
  return TaskNotifier(repository);
});
