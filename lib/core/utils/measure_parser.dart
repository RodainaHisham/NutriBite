
abstract final class MeasureParser {
  static const Map<String, _Unit> _units = {
    'g': _Unit(1),
    'gram': _Unit(1),
    'kg': _Unit(1000),
    'kilogram': _Unit(1000),
    'oz': _Unit(28.35),
    'ounce': _Unit(28.35),
    'lb': _Unit(453.6),
    'lbs': _Unit(453.6),
    'pound': _Unit(453.6),
    'ml': _Unit(1, isVolume: true),
    'l': _Unit(1000, isVolume: true),
    'litre': _Unit(1000, isVolume: true),
    'liter': _Unit(1000, isVolume: true),
    'tsp': _Unit(5, isVolume: true),
    'teaspoon': _Unit(5, isVolume: true),
    'tbsp': _Unit(15, isVolume: true),
    'tbs': _Unit(15, isVolume: true),
    'tblsp': _Unit(15, isVolume: true),
    'tablespoon': _Unit(15, isVolume: true),
    'cup': _Unit(240, isVolume: true),
  };


  static const Map<String, double> _densities = {
    'flour': 0.53,
    'sugar': 0.85,
    'butter': 0.95,
    'oil': 0.92,
    'honey': 1.4,
    'rice': 0.8,
    'milk': 1.03,
    'pasta': 0.6,
    'spaghetti': 0.6,
    'noodle': 0.5,
    'quinoa': 0.75,
    'couscous': 0.65,
  };
  static const Map<String, double> _pieceWeights = {
    'chicken breast': 170,
    'egg': 50,
    'garlic': 3,
    'onion': 110,
    'tomato': 120,
    'potato': 170,
    'carrot': 60,
    'lemon': 60,
    'lime': 45,
    'banana': 120,
    'apple': 180,
  };


  static const Set<String> _countWords = {
    'large',
    'medium',
    'small',
    'clove',
    'slice',
    'piece',
    'whole',
  };

  static const Map<String, String> _fractionChars = {
    '½': ' 1/2',
    '¼': ' 1/4',
    '¾': ' 3/4',
    '⅓': ' 1/3',
    '⅔': ' 2/3',
  };

  static final RegExp _pattern = RegExp(
    r'^(\d+/\d+|\d+(?:\.\d+)?(?:\s+\d+/\d+)?)\s*([a-z]*)',
  );

  static final RegExp _packagePattern = RegExp(
    r'^(\d+(?:\.\d+)?)\s*\(\s*(\d+(?:\.\d+)?)\s*([a-z]+)\.?\s*\)',
  );

  static double? toGrams(String measure, {String ingredientName = ''}) {
    final text = _normalize(measure);

    final package = _packagePattern.firstMatch(text);
    if (package != null) return _packageGrams(package, ingredientName);

    final match = _pattern.firstMatch(text);
    if (match == null) return null;

    final quantity = _parseQuantity(match.group(1)!);
    if (quantity == null) return null;

    final unitText = _singular(match.group(2)!);
    final unit = _units[unitText];
    if (unit != null) return _unitGrams(quantity, unit, ingredientName);

    if (unitText.isEmpty || _countWords.contains(unitText)) {
      return _pieceGrams(quantity, ingredientName);
    }
    return null;
  }

  static double _unitGrams(double amount, _Unit unit, String ingredientName) {
    final total = amount * unit.amount;
    return unit.isVolume ? total * _density(ingredientName) : total;
  }

  static double? _packageGrams(RegExpMatch match, String ingredientName) {
    final count = double.parse(match.group(1)!);
    final size = double.parse(match.group(2)!);
    final unit = _units[_singular(match.group(3)!)];
    if (unit == null) return null;

    return _unitGrams(count * size, unit, ingredientName);
  }

  static double? _pieceGrams(double count, String ingredientName) {
    final name = ' ${_words(ingredientName).join(' ')} ';

    for (final entry in _pieceWeights.entries) {
      if (name.contains(' ${entry.key} ')) return count * entry.value;
    }
    return null;
  }

  static String _normalize(String text) {
    var result = text.toLowerCase();
    _fractionChars.forEach((char, replacement) {
      result = result.replaceAll(char, replacement);
    });
    return result.trim();
  }


  static double? _parseQuantity(String text) {
    var total = 0.0;

    for (final part in text.split(RegExp(r'\s+'))) {
      final value = _parseNumber(part);
      if (value == null) return null;
      total += value;
    }

    return total;
  }

  static double? _parseNumber(String text) {
    if (!text.contains('/')) return double.tryParse(text);

    final parts = text.split('/');
    final top = double.tryParse(parts[0]);
    final bottom = double.tryParse(parts[1]);
    if (top == null || bottom == null || bottom == 0) return null;
    return top / bottom;
  }

  static double _density(String ingredientName) {
    final words = _words(ingredientName);

    for (final entry in _densities.entries) {
      if (words.contains(entry.key)) return entry.value;
    }
    return 1.0;
  }

  static List<String> _words(String text) {
    return text
        .toLowerCase()
        .split(RegExp(r'[^a-z]+'))
        .where((word) => word.isNotEmpty)
        .map(_singular)
        .toList();
  }


  static String _singular(String word) {
    if (word.endsWith('oes')) return word.substring(0, word.length - 2);

    final isPlural =
        word.length > 3 && word.endsWith('s') && !word.endsWith('ss');
    return isPlural ? word.substring(0, word.length - 1) : word;
  }
}

class _Unit {
  const _Unit(this.amount, {this.isVolume = false});


  final double amount;
  final bool isVolume;
}