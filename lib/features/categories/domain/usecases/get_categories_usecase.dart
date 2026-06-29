import 'package:marketplacemada/features/categories/domain/repositories/categorie_repository.dart';
import 'package:marketplacemada/features/categories/domain/entities/categorie_entity.dart';

class GetCategoriesUseCase {
  final CategorieRepository repository;

  GetCategoriesUseCase(this.repository);

  Future<List<CategorieEntity>> call() {
    return repository.getCategories();
  }
}
