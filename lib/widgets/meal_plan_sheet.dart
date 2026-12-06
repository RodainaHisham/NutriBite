import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/constants/weekdays.dart';
import '../models/meal_plan_entry.dart';
import '../models/recipe.dart';
import '../providers/meal_plan_provider.dart';
import 'pill_chip.dart';

class MealPlanSheet extends ConsumerStatefulWidget {
  const MealPlanSheet({super.key, required this.recipe});

  final Recipe recipe;

  @override
  ConsumerState<MealPlanSheet> createState() => _MealPlanSheetState();
}

class _MealPlanSheetState extends ConsumerState<MealPlanSheet> {
  int _day = Weekdays.todayIndex;
  MealType _meal = MealType.dinner;

  void _save() {
    final messenger = ScaffoldMessenger.of(context);
    final message =
        'Added to ${Weekdays.names[_day]} ${_meal.label.toLowerCase()}';

    ref
        .read(mealPlanProvider.notifier)
        .assign(MealPlanEntry(day: _day, meal: _meal, recipe: widget.recipe));

    Navigator.of(context).pop();
    messenger.showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Add to meal plan', style: theme.textTheme.titleLarge),
            const SizedBox(height: 4),
            Text(
              widget.recipe.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.bodySmall,
            ),
            const SizedBox(height: 20),
            Text('Day', style: theme.textTheme.titleMedium),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (var i = 0; i < Weekdays.short.length; i++)
                  PillChip(
                    label: Weekdays.short[i],
                    isSelected: _day == i,
                    onTap: () => setState(() => _day = i),
                  ),
              ],
            ),
            const SizedBox(height: 20),
            Text('Meal', style: theme.textTheme.titleMedium),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final meal in MealType.values)
                  PillChip(
                    label: meal.label,
                    isSelected: _meal == meal,
                    onTap: () => setState(() => _meal = meal),
                  ),
              ],
            ),
            const SizedBox(height: 24),
            FilledButton(onPressed: _save, child: const Text('Add to plan')),
          ],
        ),
      ),
    );
  }
}