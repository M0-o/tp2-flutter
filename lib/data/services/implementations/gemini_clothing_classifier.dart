import 'dart:typed_data';

import 'package:firebase_ai/firebase_ai.dart';
import 'package:tp2/data/models/clothing_category.dart';
import 'package:tp2/data/services/interfaces/clothing_classifier.dart';

class GeminiClothingClassifier implements ClothingClassifier {
  GeminiClothingClassifier({FirebaseAI? ai})
    : _ai = ai ?? FirebaseAI.googleAI();

  final FirebaseAI _ai;

  static const _modelName = String.fromEnvironment(
    'GEMINI_MODEL',
    defaultValue: 'gemini-3.5-flash-lite',
  );

  static const _prompt =
      'Tu es un classificateur de vêtements. Regarde attentivement l\'image '
      'et choisis exactement une catégorie parmi la liste fournie. '
      'Réponds uniquement avec la catégorie, sans phrase ni ponctuation.';

  @override
  Future<String> classify(Uint8List imageBytes, String mimeType) async {
    final model = _ai.generativeModel(
      model: _modelName,
      generationConfig: GenerationConfig(
        responseMimeType: 'text/x.enum',
        responseSchema: Schema.enumString(enumValues: clothingCategories),
      ),
    );

    final response = await model.generateContent([
      Content.multi([TextPart(_prompt), InlineDataPart(mimeType, imageBytes)]),
    ]);

    final text = response.text;
    if (text == null || text.trim().isEmpty) {
      throw StateError('Le modèle n\'a renvoyé aucune catégorie');
    }
    return normalizeCategory(text);
  }
}
