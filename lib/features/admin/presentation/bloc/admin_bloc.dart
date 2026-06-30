import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:marketplacemada/features/admin/domain/repositories/admin_repository.dart';
import 'package:marketplacemada/features/admin/presentation/bloc/admin_event.dart';
import 'package:marketplacemada/features/admin/presentation/bloc/admin_state.dart';

class AdminBloc extends Bloc<AdminEvent, AdminState> {
  final AdminRepository adminRepository;

  AdminBloc({required this.adminRepository}) : super(AdminInitial()) {
    on<LoadAdminDashboard>(_onLoadDashboard);
    on<LoadAdminUsers>(_onLoadUsers);
    on<SuspendUser>(_onSuspendUser);
    on<LoadAdminCategories>(_onLoadCategories);
    on<CreateCategory>(_onCreateCategory);
    on<UpdateCategory>(_onUpdateCategory);
    on<DeleteCategory>(_onDeleteCategory);
    on<LoadAdminProducts>(_onLoadProducts);
    on<UpdateProductStatut>(_onUpdateProductStatut);
    on<DeleteAdminProduct>(_onDeleteProduct);
    on<LoadAdminReviews>(_onLoadReviews);
    on<DeleteAdminReview>(_onDeleteReview);
  }

  Future<void> _onLoadDashboard(LoadAdminDashboard event, Emitter<AdminState> emit) async {
    emit(AdminLoading());
    try {
      final stats = await adminRepository.getStats();
      emit(AdminDashboardLoaded(stats));
    } catch (e) {
      emit(AdminError('Erreur chargement tableau de bord: ${e.toString()}'));
    }
  }

  Future<void> _onLoadUsers(LoadAdminUsers event, Emitter<AdminState> emit) async {
    emit(AdminLoading());
    try {
      final users = await adminRepository.getAllUsers();
      emit(AdminUsersLoaded(users));
    } catch (e) {
      emit(AdminError('Erreur chargement utilisateurs: ${e.toString()}'));
    }
  }

  Future<void> _onSuspendUser(SuspendUser event, Emitter<AdminState> emit) async {
    try {
      await adminRepository.suspendUser(event.userId, event.suspend);
      emit(AdminActionSuccess(event.suspend ? 'Compte suspendu' : 'Compte réactivé'));
      add(LoadAdminUsers());
    } catch (e) {
      emit(AdminError('Erreur: ${e.toString()}'));
    }
  }

  Future<void> _onLoadCategories(LoadAdminCategories event, Emitter<AdminState> emit) async {
    emit(AdminLoading());
    try {
      final categories = await adminRepository.getAllCategories();
      emit(AdminCategoriesLoaded(categories));
    } catch (e) {
      emit(AdminError('Erreur chargement catégories: ${e.toString()}'));
    }
  }

  Future<void> _onCreateCategory(CreateCategory event, Emitter<AdminState> emit) async {
    try {
      await adminRepository.createCategory(event.data);
      emit(const AdminActionSuccess('Catégorie créée'));
      add(LoadAdminCategories());
    } catch (e) {
      emit(AdminError('Erreur création catégorie: ${e.toString()}'));
    }
  }

  Future<void> _onUpdateCategory(UpdateCategory event, Emitter<AdminState> emit) async {
    try {
      await adminRepository.updateCategory(event.id, event.data);
      emit(const AdminActionSuccess('Catégorie modifiée'));
      add(LoadAdminCategories());
    } catch (e) {
      emit(AdminError('Erreur modification catégorie: ${e.toString()}'));
    }
  }

  Future<void> _onDeleteCategory(DeleteCategory event, Emitter<AdminState> emit) async {
    try {
      await adminRepository.deleteCategory(event.id);
      emit(const AdminActionSuccess('Catégorie supprimée'));
      add(LoadAdminCategories());
    } catch (e) {
      emit(AdminError('Erreur suppression catégorie: ${e.toString()}'));
    }
  }

  Future<void> _onLoadProducts(LoadAdminProducts event, Emitter<AdminState> emit) async {
    emit(AdminLoading());
    try {
      final products = await adminRepository.getAllProducts();
      emit(AdminProductsLoaded(products));
    } catch (e) {
      emit(AdminError('Erreur chargement produits: ${e.toString()}'));
    }
  }

  Future<void> _onUpdateProductStatut(UpdateProductStatut event, Emitter<AdminState> emit) async {
    try {
      await adminRepository.updateProductStatut(event.id, event.statut);
      emit(AdminActionSuccess('Produit ${event.statut == 'SUSPENDU' ? 'suspendu' : 'réactivé'}'));
      add(LoadAdminProducts());
    } catch (e) {
      emit(AdminError('Erreur: ${e.toString()}'));
    }
  }

  Future<void> _onDeleteProduct(DeleteAdminProduct event, Emitter<AdminState> emit) async {
    try {
      await adminRepository.deleteProduct(event.id);
      emit(const AdminActionSuccess('Produit supprimé'));
      add(LoadAdminProducts());
    } catch (e) {
      emit(AdminError('Erreur suppression produit: ${e.toString()}'));
    }
  }

  Future<void> _onLoadReviews(LoadAdminReviews event, Emitter<AdminState> emit) async {
    emit(AdminLoading());
    try {
      final reviews = await adminRepository.getAllReviews();
      emit(AdminReviewsLoaded(reviews));
    } catch (e) {
      emit(AdminError('Erreur chargement avis: ${e.toString()}'));
    }
  }

  Future<void> _onDeleteReview(DeleteAdminReview event, Emitter<AdminState> emit) async {
    try {
      await adminRepository.deleteReview(event.id);
      emit(const AdminActionSuccess('Avis supprimé'));
      add(LoadAdminReviews());
    } catch (e) {
      emit(AdminError('Erreur suppression avis: ${e.toString()}'));
    }
  }
}