import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/weekdays.dart';
import '../../core/router/app_routes.dart';
import '../../providers/meal_plan_provider.dart';
import '../../widgets/meal_plan_day_card.dart';

class MealPlannerScreen extends ConsumerWidget {
  const MealPlannerScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final plan = ref.watch(mealPlanProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Meal Planner')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 700),
          child: Column(
            children: [
              if (plan.isEmpty)
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                  child: Text(
                    'Open any recipe and tap "Add to meal plan" '
                        'to fill your week.',
                    style: theme.textTheme.bodySmall,
                  ),
                ),
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: Weekdays.names.length,
                  separatorBuilder: (context, index) =>
                  const SizedBox(height: 12),
                  itemBuilder: (context, day) => MealPlanDayCard(
                    day: day,
                    isToday: day == Weekdays.todayIndex,
                    entries: plan.where((entry) => entry.day == day).toList(),
                    onOpen: (recipe) =>
                        context.push(AppRoutes.recipeLocation(recipe.id)),
                    onRemove: (meal) => ref
                        .read(mealPlanProvider.notifier)
                        .remove(day, meal),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}