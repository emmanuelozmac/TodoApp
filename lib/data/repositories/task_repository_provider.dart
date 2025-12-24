import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:new_todo_app/data/data.dart';

final taskRepositoryProvider = Provider<TaskRepositories>((ref) {
  final datasource = ref.watch(taskDataSourceProvider);
  return TaskRepositoryImpl(datasource);
});
