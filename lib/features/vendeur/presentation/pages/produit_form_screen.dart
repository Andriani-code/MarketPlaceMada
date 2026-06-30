import 'package:marketplacemada/core/app_export.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:marketplacemada/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:marketplacemada/features/auth/presentation/bloc/auth_state.dart';
import 'package:marketplacemada/features/categories/presentation/bloc/categorie_bloc.dart';
import 'package:marketplacemada/features/categories/presentation/bloc/categorie_event.dart';
import 'package:marketplacemada/features/categories/presentation/bloc/categorie_state.dart';
import 'package:marketplacemada/features/vendeur/presentation/bloc/vendeur_bloc.dart';
import 'package:marketplacemada/features/vendeur/presentation/bloc/vendeur_event.dart';
import 'package:marketplacemada/features/vendeur/presentation/bloc/vendeur_state.dart';
import 'package:marketplacemada/features/produits/domain/entities/produit_entity.dart';

class ProduitFormScreen extends StatefulWidget {
  final ProduitEntity? product;

  const ProduitFormScreen({super.key, this.product});

  @override
  State<ProduitFormScreen> createState() => _ProduitFormScreenState();
}

class _ProduitFormScreenState extends State<ProduitFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nomController;
  late TextEditingController _descController;
  late TextEditingController _prixController;
  late TextEditingController _stockController;
  late TextEditingController _imageUrlController;
  int? _selectedCategoryId;

  // Madagascar-themed high quality product placeholders
  final List<Map<String, String>> _placeholders = [
    {
      'name': 'Panier en Raphia',
      'url': 'https://images.unsplash.com/photo-1544816155-12df9643f363?q=80&w=600&auto=format&fit=crop'
    },
    {
      'name': 'Vanille de Madagascar',
      'url': 'https://images.unsplash.com/photo-1509358271058-acd22cc93898?q=80&w=600&auto=format&fit=crop'
    },
    {
      'name': 'Chapeau Artisanal',
      'url': 'https://images.unsplash.com/photo-1590736969955-71cb94801750?q=80&w=600&auto=format&fit=crop'
    },
    {
      'name': 'Miel Sauvage',
      'url': 'https://images.unsplash.com/photo-1587049352846-4a222e784d38?q=80&w=600&auto=format&fit=crop'
    },
    {
      'name': 'Sculpture en Bois',
      'url': 'https://images.unsplash.com/photo-1606744824163-985d376605aa?q=80&w=600&auto=format&fit=crop'
    },
    {
      'name': 'Épices & Girofle',
      'url': 'https://images.unsplash.com/photo-1596040033229-a9821ebd058d?q=80&w=600&auto=format&fit=crop'
    },
  ];

  @override
  void initState() {
    super.initState();
    _nomController = TextEditingController(text: widget.product?.nom ?? '');
    _descController = TextEditingController(text: widget.product?.description ?? '');
    _prixController = TextEditingController(
        text: widget.product != null ? '${widget.product!.prix.toInt()}' : '');
    _stockController =
        TextEditingController(text: widget.product != null ? '${widget.product!.stock}' : '');
    _imageUrlController = TextEditingController(text: widget.product?.imageUrl ?? '');
    _selectedCategoryId = widget.product?.idCategorie;

    // Load categories
    context.read<CategorieBloc>().add(const LoadCategories());
  }

  @override
  void dispose() {
    _nomController.dispose();
    _descController.dispose();
    _prixController.dispose();
    _stockController.dispose();
    _imageUrlController.dispose();
    super.dispose();
  }

  void _onSave() {
    if (_formKey.currentState!.validate()) {
      if (_selectedCategoryId == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Veuillez sélectionner une catégorie.'),
            backgroundColor: AppTheme.error,
          ),
        );
        return;
      }

      final authState = context.read<AuthBloc>().state;
      if (authState is AuthAuthenticated) {
        final sellerId = authState.user.id;

        final productData = {
          'nom': _nomController.text.trim(),
          'description': _descController.text.trim(),
          'prix': double.parse(_prixController.text.trim()),
          'stock': int.parse(_stockController.text.trim()),
          'id_categorie': _selectedCategoryId,
          'id_vendeur': sellerId,
          'statut_produit': 'ACTIF',
        };

        final imageUrl = _imageUrlController.text.trim().isNotEmpty
            ? _imageUrlController.text.trim()
            : 'https://images.unsplash.com/photo-1544816155-12df9643f363?q=80&w=600&auto=format&fit=crop'; // fallback image

        final imageUrls = [imageUrl];

        if (widget.product != null) {
          // Update mode
          context.read<VendeurBloc>().add(
                UpdateProduitEvent(
                  idProduit: widget.product!.idProduit,
                  productData: productData,
                  imageUrls: imageUrls,
                  idVendeur: sellerId,
                ),
              );
        } else {
          // Create mode
          context.read<VendeurBloc>().add(
                CreateProduitEvent(
                  productData: productData,
                  imageUrls: imageUrls,
                  idVendeur: sellerId,
                ),
              );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isEdit = widget.product != null;

    return Scaffold(
      backgroundColor: AppTheme.backgroundLight,
      appBar: AppBar(
        title: Text(isEdit ? 'Modifier Produit' : 'Ajouter Produit'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
      ),
      body: BlocListener<VendeurBloc, VendeurState>(
        listener: (context, state) {
          if (state is VendeurActionSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message), backgroundColor: AppTheme.primary),
            );
            context.pop(); // Go back after success
          } else if (state is VendeurError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message), backgroundColor: AppTheme.error),
            );
          }
        },
        child: BlocBuilder<VendeurBloc, VendeurState>(
          builder: (context, state) {
            final isLoading = state is VendeurLoading;

            return SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Product Name
                      TextFormField(
                        controller: _nomController,
                        decoration: const InputDecoration(
                          labelText: 'Nom du produit *',
                          hintText: 'Ex: Panier Raphia de Fort-Dauphin',
                        ),
                        validator: (value) =>
                            value == null || value.trim().isEmpty ? 'Nom requis' : null,
                      ),
                      const SizedBox(height: 16),

                      // Description
                      TextFormField(
                        controller: _descController,
                        maxLines: 3,
                        decoration: const InputDecoration(
                          labelText: 'Description',
                          hintText: 'Détails sur la fabrication, taille, matière...',
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Price and Stock row
                      Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              controller: _prixController,
                              keyboardType: TextInputType.number,
                              decoration: const InputDecoration(
                                labelText: 'Prix (Ar) *',
                                hintText: 'Ex: 25000',
                              ),
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) return 'Prix requis';
                                if (double.tryParse(value) == null || double.parse(value) < 0) {
                                  return 'Prix invalide';
                                }
                                return null;
                              },
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: TextFormField(
                              controller: _stockController,
                              keyboardType: TextInputType.number,
                              decoration: const InputDecoration(
                                labelText: 'Stock initial *',
                                hintText: 'Ex: 10',
                              ),
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) return 'Stock requis';
                                if (int.tryParse(value) == null || int.parse(value) < 0) {
                                  return 'Stock invalide';
                                }
                                return null;
                              },
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),

                      // Category Dropdown from CategorieBloc
                      BlocBuilder<CategorieBloc, CategorieState>(
                        builder: (context, catState) {
                          if (catState is CategorieLoading) {
                            return const SizedBox(
                              height: 55,
                              child: Center(child: CircularProgressIndicator()),
                            );
                          }

                          if (catState is CategorieLoaded) {
                            return Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: const Color(0xFFE0E0E0)),
                              ),
                              child: DropdownButtonHideUnderline(
                                child: DropdownButton<int>(
                                  value: _selectedCategoryId,
                                  isExpanded: true,
                                  hint: const Text('Sélectionner une catégorie *'),
                                  items: catState.categories.map((cat) {
                                    return DropdownMenuItem<int>(
                                      value: cat.idCategorie,
                                      child: Text(cat.nom),
                                    );
                                  }).toList(),
                                  onChanged: (val) {
                                    setState(() {
                                      _selectedCategoryId = val;
                                    });
                                  },
                                ),
                              ),
                            );
                          }

                          return const SizedBox(
                            height: 55,
                            child: Center(child: Text('Erreur de chargement des catégories')),
                          );
                        },
                      ),
                      const SizedBox(height: 20),

                      // Image URL input
                      TextFormField(
                        controller: _imageUrlController,
                        decoration: const InputDecoration(
                          labelText: "URL de l'image du produit",
                          hintText: 'https://...',
                        ),
                        onChanged: (_) {
                          setState(() {});
                        },
                      ),
                      const SizedBox(height: 14),

                      // Previews / Placeholders Picker
                      const Text(
                        'Ou sélectionnez une image type de Madagascar :',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF555555),
                        ),
                      ),
                      const SizedBox(height: 8),
                      SizedBox(
                        height: 90,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          physics: const BouncingScrollPhysics(),
                          itemCount: _placeholders.length,
                          itemBuilder: (context, idx) {
                            final placeholder = _placeholders[idx];
                            final isSelected =
                                _imageUrlController.text.trim() == placeholder['url'];

                            return GestureDetector(
                              onTap: () {
                                setState(() {
                                  _imageUrlController.text = placeholder['url']!;
                                });
                              },
                              child: Container(
                                margin: const EdgeInsets.only(right: 10),
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: isSelected ? AppTheme.primary : Colors.transparent,
                                    width: 2.5,
                                  ),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: Image.network(
                                    placeholder['url']!,
                                    width: 80,
                                    height: 80,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 30),

                      // Save Button
                      SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: ElevatedButton(
                          onPressed: isLoading ? null : _onSave,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppTheme.primary,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: isLoading
                              ? const CircularProgressIndicator(color: Colors.white)
                              : Text(
                                  isEdit ? 'Mettre à jour' : 'Ajouter le produit',
                                  style: const TextStyle(fontSize: 15, color: Colors.white),
                                ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
