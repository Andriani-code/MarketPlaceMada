import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:market_place_mada/features/home/domain/entities/home_entities.dart';
import 'package:market_place_mada/features/home/domain/usecases/get_home_data_usecase.dart';
import 'package:market_place_mada/features/products/data/models/product_model.dart';

// States
abstract class HomeState {}
class HomeLoading extends HomeState {}
class HomeLoaded extends HomeState {
  final List<BannerEntity> banners;
  final List<CategoryEntity> categories;
  final List<ProductModel> popularProducts;

  HomeLoaded(this.banners, this.categories, this.popularProducts);
}
class HomeError extends HomeState {
  final String message;
  HomeError(this.message);
}

// Events
abstract class HomeEvent {}
class LoadHomeData extends HomeEvent {}

// Bloc
class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final GetHomeDataUseCase _getHomeDataUseCase;

  HomeBloc(this._getHomeDataUseCase) : super(HomeLoading()) {
    on<LoadHomeData>((event, emit) async {
      emit(HomeLoading());
      try {
        final data = await _getHomeDataUseCase.call();
        emit(HomeLoaded(data.banners, data.categories, data.popularProducts));
      } catch (e) {
        emit(HomeError(e.toString()));
      }
    });
  }
}
