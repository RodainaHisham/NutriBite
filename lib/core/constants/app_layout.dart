import 'package:flutter/rendering.dart';

abstract final class AppLayout {
  static const SliverGridDelegate recipeGrid =
  SliverGridDelegateWithMaxCrossAxisExtent(
    maxCrossAxisExtent: 220,
    mainAxisSpacing: 12,
    crossAxisSpacing: 12,
    childAspectRatio: 0.8,
  );
}