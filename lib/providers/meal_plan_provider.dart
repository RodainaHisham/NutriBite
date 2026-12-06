import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/meal_plan_entry.dart';
import 'storage_provider.dart';

class MealPlanNotifier extends Notifier<List<MealPlanEntry>> {
  @override
  List<MealPlanEntry> build() =>
      ref.read(storageServiceProvider).readMealPlan();


  Future<void> assign(MealPlanEntry entry) {
    return _update([
      ...state.where((saved) => !saved.isSlot(entry.day, entry.meal)),
      entry,
    ]);
  }

  Future<void> remove(int day, MealType meal) {
    return _update(
      state.where((saved) => !saved.isSlot(day, meal)).toList(),
    );
  }

  Future<void> _update(List<MealPlanEntry> updated) {
    state = updated;
    return ref.read(storageServiceProvider).saveMealPlan(updated);
  }
}

final mealPlanProvider = NotifierProvider<MealPlanNotifier, List<MealPlanEntry>>(
  MealPlanNotifier.new,
);