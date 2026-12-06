import '../../models/food_match.dart';

abstract final class FoodMatcher {

  static const Set<String> _processedWords = {
    'lunchmeat',
    'luncheon',
    'canned',
    'frozen',
    'cooked',
    'fried',
    'baked',
    'roasted',
    'boiled',
    'grilled',
    'stewed',
    'smoked',
    'sauce',
    'soup',
    'dried',
    'mix',
    'puffed',
    'babyfood',
    'strained',
  };

  static FoodMatch? pickBest(String query, List<FoodMatch> candidates) {
    final queryWords = _tokens(query).toSet();

    FoodMatch? best;
    var bestScore = double.negativeInfinity;

    for (final candidate in candidates) {
      final tokens = _tokens(candidate.description);
      final words = tokens.toSet();

      final matched = queryWords.where(words.contains).length;
      if (matched == 0) continue;

      var score = matched * 10.0;


      if (tokens.isNotEmpty && queryWords.contains(tokens.first)) score += 4;


      final wantsCooked = queryWords.contains('cooked');
      if (words.contains('raw') && !queryWords.contains('raw') && !wantsCooked) {
        score += 5;
      }

      final processed = _processedWords
          .where((word) => words.contains(word) && !queryWords.contains(word))
          .length;
      score -= processed * 6;


      score -= tokens.length * 0.1;

      if (score > bestScore) {
        best = candidate;
        bestScore = score;
      }
    }

    return best;
  }

  static List<String> _tokens(String text) {
    return text
        .toLowerCase()
        .split(RegExp(r'[^a-z]+'))
        .where((word) => word.isNotEmpty)
        .map(_singular)
        .toList();
  }


  static String _singular(String word) {
    return word.length > 3 && word.endsWith('s')
        ? word.substring(0, word.length - 1)
        : word;
  }
}