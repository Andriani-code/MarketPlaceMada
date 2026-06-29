import 'package:marketplacemada/features/categories/domain/entities/categorie_entity.dart';

abstract class CategorieRepository {
  Future<List<CategorieEntity>> getCategories();
}
