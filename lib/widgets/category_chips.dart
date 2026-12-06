import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/discover_provider.dart';
import 'pill_chip.dart';

class CategoryChips extends ConsumerWidget {
  const CategoryChips({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final categories = ref.watch(categoriesProvider);
    final selected = ref.watch(selectedCategoryProvider);
    final isSearching = ref.watch(searchQueryProvider).isNotEmpty;

    return SizedBox(
      height: 44,
      child: categories.when(
        data: (names) => ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          itemCount: names.length,
          separatorBuilder: (context, index) => const SizedBox(width: 8),
          itemBuilder: (context, index) {
            final name = names[index];
            return PillChip(
              label: name,
              isSelected: !isSearching && name == selected,
              onTap: () =>
                  ref.read(selectedCategoryProvider.notifier).select(name),
            );
          },
        ),
        loading: () => const Center(
          child: SizedBox(
            width: 24,
            height: 24,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
        ),
        error: (error, stackTrace) => Align(
          alignment: Alignment.centerLeft,
          child: TextButton.icon(
            onPressed: () => ref.invalidate(categoriesProvider),
            icon: const Icon(Icons.refresh_rounded),
            label: const Text('Could not load categories. Tap to retry'),
          ),
        ),
      ),
    );
  }
}

