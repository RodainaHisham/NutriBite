import 'package:flutter/material.dart';

import '../models/recipe.dart';

class UserRecipeTile extends StatelessWidget {
  const UserRecipeTile({
    super.key,
    required this.recipe,
    required this.onTap,
    required this.onDelete,
  });

  final Recipe recipe;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: ListTile(
        onTap: onTap,
        contentPadding: const EdgeInsets.only(left: 16, right: 4),
        title: Text(recipe.name, maxLines: 1, overflow: TextOverflow.ellipsis),
        subtitle: Text(
          '${recipe.category} · ${recipe.ingredients.length} ingredients',
          style: theme.textTheme.bodySmall,
        ),
        trailing: IconButton(
          tooltip: 'Delete recipe',
          icon: const Icon(Icons.delete_outline_rounded),
          onPressed: onDelete,
        ),
      ),
    );
  }
}