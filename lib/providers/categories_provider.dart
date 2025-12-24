import 'package:flutter_riverpod/legacy.dart';
import 'package:new_todo_app/utils/utils.dart';

final categoriesProvider = StateProvider.autoDispose<TaskCategories>((ref) {
  return TaskCategories.others;
});
