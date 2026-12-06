const List<String> clothingCategories = [
  'Pantalon',
  'Short',
  'Haut',
  'Robe',
  'Jupe',
  'Veste',
  'Manteau',
  'Chaussures',
  'Accessoire',
  'Autre',
];

/// Maps the model output to one of [clothingCategories], falling back to
/// "Autre" when the value is not part of the allowed list.
String normalizeCategory(String raw) {
  final cleaned = raw.trim().toLowerCase();
  for (final category in clothingCategories) {
    if (category.toLowerCase() == cleaned) return category;
  }
  return 'Autre';
}
