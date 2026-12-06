import 'package:tp2/data/models/clothing.dart';

abstract class ClothesService {
  Future<List<Clothing>> getAll();
  Future<Clothing> add(Clothing item);
}
