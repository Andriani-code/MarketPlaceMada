import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/repositories/cart_repository_impl.dart';
import 'cart_event.dart';
import 'cart_state.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  final CartRepository repository;

  CartBloc(this.repository) : super(CartInitial()) {
    on<LoadCart>(_onLoadCart);
  }

  Future<void> _onLoadCart(
    LoadCart event,
    Emitter<CartState> emit,
  ) async {
    emit(CartLoading());
    try {
      // TODO: Replace 'dummy-user-id' with actual user ID from AuthBloc/Service
      final items = await repository.getCartItems('dummy-user-id');
      emit(CartLoaded(items: items));
    } catch (e) {
      emit(CartError(e.toString()));
    }
  }
}
