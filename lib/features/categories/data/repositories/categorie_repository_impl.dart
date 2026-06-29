import 'package:marketplacemada/features/categories/data/datasources/categorie_remote_datasource.dart';
import 'package:marketplacemada/features/categories/domain/entities/categorie_entity.dart';
import 'package:marketplacemada/features/categories/domain/repositories/categorie_repository.dart';

class CategorieRepositoryImpl implements CategorieRepository {
  final CategorieRemoteDataSource remoteDataSource;

  CategorieRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<CategorieEntity>> getCategories() async {
    return await remoteDataSource.getCategories();
  }
}
