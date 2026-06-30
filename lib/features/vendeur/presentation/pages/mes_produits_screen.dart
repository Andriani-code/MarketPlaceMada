import 'package:marketplacemada/core/app_export.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:marketplacemada/app/router/app_router.dart';
import 'package:marketplacemada/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:marketplacemada/features/auth/presentation/bloc/auth_state.dart';
import 'package:marketplacemada/features/vendeur/presentation/bloc/vendeur_bloc.dart';
import 'package:marketplacemada/features/vendeur/presentation/bloc/vendeur_event.dart';
import 'package:marketplacemada/features/vendeur/presentation/bloc/vendeur_state.dart';
import 'package:marketplacemada/features/produits/domain/entities/produit_entity.dart';

class MesProduitsScreen extends StatefulWidget {
  const MesProduitsScreen({super.key});

  @override
  State<MesProduitsScreen> createState() => _MesProduitsScreenState();
}

class _MesProduitsScreenState extends State<MesProduitsScreen> {
  @override
  void initState() {
    super.initState();
    _loadProduits();
  }

  void _loadProduits() {
    final authState = context.read<AuthBloc>().state;
    if (authState is AuthAuthenticated) {
      context.read<VendeurBloc>().add(GetMesProduitsEvent(authState.user.id));
    }
  }

  String _formatPrice(double price) {
    final p = price.toInt();
    if (p >= 1000) {
      final thousands = p ~/ 1000;
      final remainder = p % 1000;
      if (remainder == 0) return '$thousands 000';
      return '$thousands ${remainder.toString().padLeft(3, '0')}';
    }
    return '$p';
  }

  void _onEditStock(ProduitEntity product) {
    final TextEditingController stockController =
        TextEditingController(text: '${product.stock}');

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(
          'Mettre à jour le stock - ${product.nom}',
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
        ),
        content: TextField(
          controller: stockController,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            labelText: 'Niveau de stock',
            hintText: 'Ex: 10',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Annuler', style: TextStyle(color: Color(0xFF888888))),
          ),
          ElevatedButton(
            onPressed: () {
              final newStock = int.tryParse(stockController.text);
              if (newStock != null && newStock >= 0) {
                Navigator.pop(ctx);
                final authState = context.read<AuthBloc>().state;
                if (authState is AuthAuthenticated) {
                  context.read<VendeurBloc>().add(
                        UpdateStockEvent(
                          idProduit: product.idProduit,
                          stock: newStock,
                          idVendeur: authState.user.id,
                        ),
                      );
                }
              }
            },
            child: const Text('Enregistrer'),
          ),
        ],
      ),
    );
  }

  void _onDeleteProduct(ProduitEntity product) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Supprimer le produit ?', style: TextStyle(fontWeight: FontWeight.w800)),
        content: Text('Voulez-vous vraiment supprimer "${product.nom}" ? Cette action est irréversible.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Annuler', style: TextStyle(color: Color(0xFF888888))),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(ctx);
              final authState = context.read<AuthBloc>().state;
              if (authState is AuthAuthenticated) {
                context.read<VendeurBloc>().add(
                      DeleteProduitEvent(
                        idProduit: product.idProduit,
                        idVendeur: authState.user.id,
                      ),
                    );
              }
            },
            style: ElevatedButton.styleFrom(backgroundColor: AppTheme.error),
            child: const Text('Supprimer', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundLight,
      appBar: AppBar(
        title: const Text('Mes Produits'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.push(AppRoutes.vendeur + '/produit-form');
        },
        backgroundColor: AppTheme.primary,
        child: const Icon(Icons.add, color: Colors.white),
      ),
      body: BlocListener<VendeurBloc, VendeurState>(
        listener: (context, state) {
          if (state is VendeurActionSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message), backgroundColor: AppTheme.primary),
            );
            _loadProduits();
          }
        },
        child: BlocBuilder<VendeurBloc, VendeurState>(
          builder: (context, state) {
            if (state is VendeurLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            // In case dashboard loaded, we can map to products or load products
            List<ProduitEntity> products = [];
            if (state is MesProduitsLoaded) {
              products = state.produits;
            } else if (state is VendeurDashboardLoaded) {
              products = state.produits;
            }

            if (products.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.store_outlined, size: 64, color: Color(0xFFCCCCCC)),
                    const SizedBox(height: 16),
                    const Text(
                      'Aucun produit en vente',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Color(0xFF888888)),
                    ),
                    const SizedBox(height: 8),
                    const Text('Ajoutez votre premier produit en cliquant sur le bouton +'),
                    const SizedBox(height: 24),
                    ElevatedButton(
                      onPressed: () {
                        context.push(AppRoutes.vendeur + '/produit-form');
                      },
                      child: const Text('Créer un produit'),
                    ),
                  ],
                ),
              );
            }

            return RefreshIndicator(
              onRefresh: () async => _loadProduits(),
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                physics: const BouncingScrollPhysics(),
                itemCount: products.length,
                itemBuilder: (context, index) {
                  final product = products[index];
                  final bool outOfStock = product.stock == 0;

                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withAlpha(5),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Row(
                        children: [
                          // Product Image
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: SizedBox(
                              width: 70,
                              height: 70,
                              child: product.imageUrl != null
                                  ? CachedNetworkImage(
                                      imageUrl: product.imageUrl!,
                                      fit: BoxFit.cover,
                                      errorWidget: (context, url, error) => Container(
                                        color: const Color(0xFFEEEEEE),
                                        child: const Icon(Icons.image, color: Colors.grey),
                                      ),
                                    )
                                  : Container(
                                      color: const Color(0xFFEEEEEE),
                                      child: const Icon(Icons.image, color: Colors.grey),
                                    ),
                            ),
                          ),
                          const SizedBox(width: 14),
                          // Details
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  product.nom,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w800,
                                    color: Color(0xFF1A1A1A),
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '${_formatPrice(product.prix)} Ar',
                                  style: const TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700,
                                    color: AppTheme.primary,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                // Stock badge
                                Row(
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                      decoration: BoxDecoration(
                                        color: outOfStock
                                            ? AppTheme.errorLight
                                            : AppTheme.primaryContainer,
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                      child: Text(
                                        outOfStock ? 'Rupture' : 'Stock: ${product.stock}',
                                        style: TextStyle(
                                          fontSize: 10,
                                          fontWeight: FontWeight.w700,
                                          color: outOfStock ? AppTheme.error : AppTheme.primary,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    // Quick Edit Stock icon button
                                    GestureDetector(
                                      onTap: () => _onEditStock(product),
                                      child: Container(
                                        padding: const EdgeInsets.all(4),
                                        decoration: BoxDecoration(
                                          border: Border.all(color: const Color(0xFFDDDDDD)),
                                          borderRadius: BorderRadius.circular(4),
                                        ),
                                        child: const Icon(Icons.edit_outlined, size: 12, color: Color(0xFF777777)),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          // Actions
                          Column(
                            children: [
                              IconButton(
                                icon: const Icon(Icons.mode_edit_outline_outlined, color: Colors.blue, size: 20),
                                onPressed: () {
                                  context.push(AppRoutes.vendeur + '/produit-form', extra: product);
                                },
                              ),
                              IconButton(
                                icon: const Icon(Icons.delete_outline, color: AppTheme.error, size: 20),
                                onPressed: () => _onDeleteProduct(product),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
