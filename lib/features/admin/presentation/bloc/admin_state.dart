import 'package:equatable/equatable.dart';

abstract class AdminState extends Equatable {
  const AdminState();

  @override
  List<Object?> get props => [];
}

class AdminInitial extends AdminState {}

class AdminLoading extends AdminState {}

class AdminDashboardLoaded extends AdminState {
  final Map<String, dynamic> stats;
  const AdminDashboardLoaded(this.stats);
  @override
  List<Object?> get props => [stats];
}

class AdminUsersLoaded extends AdminState {
  final List<Map<String, dynamic>> users;
  const AdminUsersLoaded(this.users);
  @override
  List<Object?> get props => [users];
}

class AdminCategoriesLoaded extends AdminState {
  final List<Map<String, dynamic>> categories;
  const AdminCategoriesLoaded(this.categories);
  @override
  List<Object?> get props => [categories];
}

class AdminProductsLoaded extends AdminState {
  final List<Map<String, dynamic>> products;
  const AdminProductsLoaded(this.products);
  @override
  List<Object?> get props => [products];
}

class AdminReviewsLoaded extends AdminState {
  final List<Map<String, dynamic>> reviews;
  const AdminReviewsLoaded(this.reviews);
  @override
  List<Object?> get props => [reviews];
}

class AdminActionSuccess extends AdminState {
  final String message;
  const AdminActionSuccess(this.message);
  @override
  List<Object?> get props => [message];
}

class AdminError extends AdminState {
  final String message;
  const AdminError(this.message);
  @override
  List<Object?> get props => [message];
}