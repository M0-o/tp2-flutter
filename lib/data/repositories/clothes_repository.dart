import 'package:tp2/data/models/clothing.dart';
import 'package:tp2/data/services/interfaces/clothes_service.dart';

class ClothesRepository {
  final ClothesService _service;
  ClothesRepository(this._service);

  Future<List<Clothing>> getAll() => _service.getAll();
  Future<Clothing> add(Clothing item) => _service.add(item);
}
