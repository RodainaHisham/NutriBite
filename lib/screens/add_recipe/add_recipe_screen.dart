import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/recipe_categories.dart';
import '../../core/utils/recipe_validators.dart';
import '../../providers/user_recipes_provider.dart';

class AddRecipeScreen extends ConsumerStatefulWidget {
  const AddRecipeScreen({super.key});

  @override
  ConsumerState<AddRecipeScreen> createState() => _AddRecipeScreenState();
}

class _AddRecipeScreenState extends ConsumerState<AddRecipeScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _ingredientsController = TextEditingController();
  final TextEditingController _instructionsController =
  TextEditingController();

  String? _category;

  @override
  void dispose() {
    _nameController.dispose();
    _ingredientsController.dispose();
    _instructionsController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    final messenger = ScaffoldMessenger.of(context);

    ref
        .read(userRecipesProvider.notifier)
        .add(
      name: _nameController.text,
      category: _category!,
      ingredientsText: _ingredientsController.text,
      instructions: _instructionsController.text,
    );

    context.pop();
    messenger.showSnackBar(const SnackBar(content: Text('Recipe saved')));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add a recipe')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: Form(
            key: _formKey,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                TextFormField(
                  controller: _nameController,
                  textInputAction: TextInputAction.next,
                  textCapitalization: TextCapitalization.words,
                  decoration: const InputDecoration(
                    labelText: 'Recipe name',
                    hintText: 'e.g. Lemon chicken',
                  ),
                  validator: RecipeValidators.name,
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<String>(
                  decoration: const InputDecoration(labelText: 'Category'),
                  items: [
                    for (final category in RecipeCategories.all)
                      DropdownMenuItem(value: category, child: Text(category)),
                  ],
                  onChanged: (value) => _category = value,
                  validator: RecipeValidators.category,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _ingredientsController,
                  keyboardType: TextInputType.multiline,
                  textCapitalization: TextCapitalization.sentences,
                  minLines: 4,
                  maxLines: 8,
                  decoration: const InputDecoration(
                    labelText: 'Ingredients',
                    alignLabelWithHint: true,
                    hintText: 'One per line:\nChicken breast, 200 g\nSalt',
                  ),
                  validator: RecipeValidators.ingredients,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _instructionsController,
                  keyboardType: TextInputType.multiline,
                  textCapitalization: TextCapitalization.sentences,
                  minLines: 5,
                  maxLines: 12,
                  decoration: const InputDecoration(
                    labelText: 'Instructions',
                    alignLabelWithHint: true,
                    hintText: 'Describe the steps, one per line',
                  ),
                  validator: RecipeValidators.instructions,
                ),
                const SizedBox(height: 24),
                FilledButton(
                  onPressed: _submit,
                  child: const Text('Save recipe'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}