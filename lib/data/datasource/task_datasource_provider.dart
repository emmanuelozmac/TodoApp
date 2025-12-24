import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:new_todo_app/data/data.dart';

final taskDataSourceProvider = Provider<TaskDatasource>((ref) {
  return TaskDatasource();
});
