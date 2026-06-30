import 'package:equatable/equatable.dart';

abstract class AdminEvent extends Equatable {
  const AdminEvent();

  @override
  List<Object?> get props => [];
}

class LoadAdminDashboard extends AdminEvent {}

class LoadAdminUsers extends AdminEvent {}

class SuspendUser extends AdminEvent {
  final String userId;
  final bool suspend;
  const SuspendUser({required this.userId, required this.suspend});
  @override
  List<Object?> get props => [userId, suspend];
}

class LoadAdminCategories extends AdminEvent {}

class CreateCategory extends AdminEvent {
  final Map<String, dynamic> data;
  const CreateCategory(this.data);
  @override
  List<Object?> get props => [data];
}

class UpdateCategory extends AdminEvent {
  final int id;
  final Map<String, dynamic> data;
  const UpdateCategory({required this.id, required this.data});
  @override
  List<Object?> get props => [id, data];
}

class DeleteCategory extends AdminEvent {
  final int id;
  const DeleteCategory(this.id);
  @override
  List<Object?> get props => [id];
}

class LoadAdminProducts extends AdminEvent {}

class UpdateProductStatut extends AdminEvent {
  final int id;
  final String statut;
  const UpdateProductStatut({required this.id, required this.statut});
  @override
  List<Object?> get props => [id, statut];
}

class DeleteAdminProduct extends AdminEvent {
  final int id;
  const DeleteAdminProduct(this.id);
  @override
  List<Object?> get props => [id];
}

class LoadAdminReviews extends AdminEvent {}

class DeleteAdminReview extends AdminEvent {
  final int id;
  const DeleteAdminReview(this.id);
  @override
  List<Object?> get props => [id];
}