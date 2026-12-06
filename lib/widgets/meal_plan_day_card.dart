import 'package:flutter/material.dart';

import '../core/constants/weekdays.dart';
import '../models/meal_plan_entry.dart';
import '../models/recipe.dart';
import 'recipe_image.dart';

class MealPlanDayCard extends StatelessWidget {
  const MealPlanDayCard({
    super.key,
    required this.day,
    required this.entries,
    required this.isToday,
    required this.onOpen,
    required this.onRemove,
  });

  final int day;
  final List<MealPlanEntry> entries;
  final bool isToday;
  final ValueChanged<Recipe> onOpen;
  final ValueChanged<MealType> onRemove;

  MealPlanEntry? _entryFor(MealType meal) =>
      entries.where((entry) => entry.meal == meal).firstOrNull;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(Weekdays.names[day], style: theme.textTheme.titleMedium),
                if (isToday) ...[
                  const SizedBox(width: 8),
                  Text(
                    'Today',
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: theme.colorScheme.primary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ],
            ),
            const SizedBox(height: 8),
            for (final meal in MealType.values)
              _MealSlot(
                meal: meal,
                entry: _entryFor(meal),
                onOpen: onOpen,
                onRemove: () => onRemove(meal),
              ),
          ],
        ),
      ),
    );
  }
}

class _MealSlot extends StatelessWidget {
  const _MealSlot({
    required this.meal,
    required this.entry,
    required this.onOpen,
    required this.onRemove,
  });

  final MealType meal;
  final MealPlanEntry? entry;
  final ValueChanged<Recipe> onOpen;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final planned = entry;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          SizedBox(
            width: 80,
            child: Text(meal.label, style: theme.textTheme.bodySmall),
          ),
          Expanded(
            child: planned == null
                ? Text('Nothing planned', style: theme.textTheme.bodySmall)
                : _PlannedRecipe(
              recipe: planned.recipe,
              onTap: () => onOpen(planned.recipe),
            ),
          ),
          if (planned != null)
            IconButton(
              tooltip: 'Remove',
              icon: const Icon(Icons.close_rounded),
              onPressed: onRemove,
            ),
        ],
      ),
    );
  }
}

class _PlannedRecipe extends StatelessWidget {
  const _PlannedRecipe({required this.recipe, required this.onTap});

  final Recipe recipe;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: SizedBox(
              width: 44,
              height: 44,
              child: RecipeImage(url: recipe.thumbnailUrl),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              recipe.name,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
        ],
      ),
    );
  }
}