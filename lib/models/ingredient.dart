class Ingredient {
  const Ingredient({required this.name, required this.measure});


  factory Ingredient.fromLine(String line) {
    final commaIndex = line.indexOf(',');
    if (commaIndex == -1) return Ingredient(name: line.trim(), measure: '');

    return Ingredient(
      name: line.substring(0, commaIndex).trim(),
      measure: line.substring(commaIndex + 1).trim(),
    );
  }

  final String name;
  final String measure;


  static List<Ingredient> parseLines(String text) {
    return text
        .split('\n')
        .map((line) => line.trim())
        .where((line) => line.isNotEmpty)
        .map(Ingredient.fromLine)
        .toList();
  }
}