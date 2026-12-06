import 'package:flutter/material.dart';

import '../models/recipe.dart';
import 'meal_plan_sheet.dart';

class AddToPlanButton extends StatelessWidget {
  const AddToPlanButton({super.key, required this.recipe});

  final Recipe recipe;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: () => showModalBottomSheet<void>(
        context: context,
        showDragHandle: true,
        builder: (context) => MealPlanSheet(recipe: recipe),
      ),
      icon: const Icon(Icons.calendar_month_outlined),
      label: const Text('Add to meal plan'),
    );
  }
}