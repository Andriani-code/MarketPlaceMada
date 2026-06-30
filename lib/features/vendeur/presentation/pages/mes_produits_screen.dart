import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:marketplacemada/core/app_export.dart';
import 'package:marketplacemada/app/router/app_router.dart';
import 'package:marketplacemada/features/vendeur/presentation/bloc/vendeur_bloc.dart';
import 'package:marketplacemada/features/vendeur/presentation/bloc/vendeur_state.dart';
import 'package:marketplacemada/features/vendeur/presentation/bloc/vendeur_event.dart';
import 'package:marketplacemada/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:marketplacemada/features/auth/presentation/bloc/auth_state.dart';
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
      context.read<VendeurBloc>().add(LoadMesProduits(authState.user.id));
    }
  }

  void _showStockDialog(BuildContext context, ProduitEntity produit) {
    final controller = TextEditingController(text: produit.stock.toString());
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Stock : ${produit.nom}'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Modifier la quantité en stock'),
            const SizedBox(height: 12),
            Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.remove),
                  onPressed: () {
                    final val = int.tryParse(controller.text) ?? 0;
                    if (val > 0) controller.text = (val - 1).toString();
                  },
                ),
                Expanded(
                  child: TextField(
                    controller: controller,
                    keyboardType: TextInputType.number,
                    textAlign: TextAlign.center,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      contentPadding: EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.add),
                  onPressed: () {
                    final val = int.tryParse(controller.text) ?? 0;
                    controller.text = (val + 1).toString();
                  },
                ),
              ],
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Annuler')),
          ElevatedButton(
            onPressed: () {
              final newStock = int.tryParse(controller.text) ?? produit.stock;
              context.read<VendeurBloc>().add(UpdateStock(produit.idProduit, newStock));
              Navigator.pop(ctx);
            },
            child: const Text('Enregistrer'),
          ),
        ],
      ),
    );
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

  @override
  Widget build(BuildContext context) {
    return BlocListener<VendeurBloc, VendeurState>(
      listenWhen: (prev, curr) => curr is VendeurActionSuccess,
      listener: (context, state) {
        _loadProduits();
      },
      child: Scaffold(
      appBar: AppBar(
        title: const Text('Mes Produits'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              context.push('${AppRoutes.vendeur}/produit-form');
            },
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async => _loadProduits(),
        child: BlocBuilder<VendeurBloc, VendeurState>(
          builder: (context, state) {
            if (state is VendeurLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state is MesProduitsLoaded) {
              final produits = state.produits;
              if (produits.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.inventory_2_outlined, size: 64, color: Colors.grey),
                      const SizedBox(height: 16),
                      const Text('Aucun produit', style: TextStyle(fontSize: 16, color: Colors.grey)),
                      const SizedBox(height: 8),
                      ElevatedButton(
                        onPressed: () => context.push('${AppRoutes.vendeur}/produit-form'),
                        child: const Text('Ajouter un produit'),
                      ),
                    ],
                  ),
                );
              }
              return ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: produits.length,
                itemBuilder: (context, index) {
                  final produit = produits[index];
                  return Card(
                    margin: const EdgeInsets.only(bottom: 8),
                    child: ListTile(
                      leading: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: SizedBox(
                          width: 56,
                          height: 56,
                          child: CustomImageWidget(
                            imageUrl: produit.imageUrl,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      title: Text(produit.nom, style: const TextStyle(fontWeight: FontWeight.w600)),
                      subtitle: Text('${_formatPrice(produit.prix)} Ar - Stock: ${produit.stock}'),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.inventory_2_outlined, size: 20, color: Colors.green),
                            tooltip: 'Gérer le stock',
                            onPressed: () => _showStockDialog(context, produit),
                          ),
                          IconButton(
                            icon: const Icon(Icons.edit, size: 20),
                            onPressed: () {
                              context.push('${AppRoutes.vendeur}/produit-form', extra: produit);
                            },
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete_outline, size: 20, color: Colors.red),
                            onPressed: () {
                              showDialog(
                                context: context,
                                builder: (ctx) => AlertDialog(
                                  title: const Text('Supprimer le produit'),
                                  content: Text('Voulez-vous vraiment supprimer "${produit.nom}" ?'),
                                  actions: [
                                    TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Annuler')),
                                    TextButton(
                                      onPressed: () {
                                        Navigator.pop(ctx);
                                        context.read<VendeurBloc>().add(DeleteProduit(produit.idProduit, produit.idVendeur ?? ''));
                                      },
                                      child: const Text('Supprimer', style: TextStyle(color: Colors.red)),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                      onTap: () {
                        context.push('${AppRoutes.vendeur}/produit-form', extra: produit);
                      },
                    ),
                  );
                },
              );
            }
            if (state is VendeurError) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(state.message, textAlign: TextAlign.center),
                    const SizedBox(height: 16),
                    ElevatedButton(onPressed: _loadProduits, child: const Text('Réessayer')),
                  ],
                ),
              );
            }
            return const Center(child: Text('Erreur ou vide'));
          },
        ),
      ),
    ),
  );
  }
}
