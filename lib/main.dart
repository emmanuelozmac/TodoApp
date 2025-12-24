import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:new_todo_app/app/todo_app.dart';

void main() {
  runApp(const ProviderScope(child: TodoApp()));
}
