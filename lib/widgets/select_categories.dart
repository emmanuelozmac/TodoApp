import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:new_todo_app/providers/providers.dart';
import 'package:new_todo_app/utils/utils.dart';
import 'package:new_todo_app/widgets/widgets.dart';

class SelectCategories extends ConsumerWidget {
  const SelectCategories({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedCategories = ref.watch(categoriesProvider);
    final categories = TaskCategories.values.toList();

    return SizedBox(
      height: 60,
      child: Row(
        children: [
          Text('Category', style: context.textTheme.titleLarge),
          const Gap(10),
          Expanded(
            child: ListView.separated(
              physics: const AlwaysScrollableScrollPhysics(),
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                final category = categories[index];

                return InkWell(
                  onTap: () {
                    ref.read(categoriesProvider.notifier).state = category;
                  },
                  borderRadius: BorderRadius.circular(30),
                  child: CircleContainer(
                    color: category.color.withAlpha(50),
                    child: Icon(
                      category.icon,
                      color:
                          category == selectedCategories
                              ? context.colorScheme.primary
                              : category.color,
                    ),
                  ),
                );
              },
              separatorBuilder: (context, index) => const Gap(8),
              itemCount: categories.length,
            ),
          ),
        ],
      ),
    );
  }
}
