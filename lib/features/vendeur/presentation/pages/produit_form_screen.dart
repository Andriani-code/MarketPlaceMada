import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:marketplacemada/core/services/image_picker_service.dart';
import 'package:marketplacemada/core/services/storage_service.dart';
import 'package:marketplacemada/core/di/injection_container.dart';
import 'package:marketplacemada/features/produits/domain/entities/produit_entity.dart';
import 'package:marketplacemada/features/vendeur/presentation/bloc/vendeur_bloc.dart';
import 'package:marketplacemada/features/vendeur/presentation/bloc/vendeur_event.dart';
import 'package:marketplacemada/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:marketplacemada/features/auth/presentation/bloc/auth_state.dart';
import 'package:marketplacemada/features/categories/presentation/bloc/categorie_bloc.dart';
import 'package:marketplacemada/features/categories/presentation/bloc/categorie_state.dart';
import 'package:marketplacemada/features/categories/presentation/bloc/categorie_event.dart';

class ProduitFormScreen extends StatefulWidget {
  final ProduitEntity? product;
  const ProduitFormScreen({super.key, this.product});

  @override
  State<ProduitFormScreen> createState() => _ProduitFormScreenState();
}

class _ProduitFormScreenState extends State<ProduitFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nomController;
  late TextEditingController _prixController;
  late TextEditingController _stockController;
  late TextEditingController _descriptionController;
  int? _selectedCategorieId;
  Uint8List? _selectedImageBytes;
  String? _selectedImageName;
  bool _isLoading = false;

  final _imagePickerService = sl<ImagePickerService>();
  final _storageService = sl<StorageService>();

  @override
  void initState() {
    super.initState();
    _nomController = TextEditingController(text: widget.product?.nom ?? '');
    _prixController = TextEditingController(text: widget.product?.prix.toString() ?? '');
    _stockController = TextEditingController(text: widget.product?.stock.toString() ?? '');
    _descriptionController = TextEditingController(text: widget.product?.description ?? '');
    _selectedCategorieId = widget.product?.idCategorie;
    context.read<CategorieBloc>().add(const LoadCategories());
  }

  @override
  void dispose() {
    _nomController.dispose();
    _prixController.dispose();
    _stockController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final bytes = await _imagePickerService.pickImageBytes();
    if (bytes != null) {
      setState(() {
        _selectedImageBytes = bytes;
        _selectedImageName = 'product_${DateTime.now().millisecondsSinceEpoch}.jpg';
      });
    }
  }

  Future<void> _saveProduct() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    final authState = context.read<AuthBloc>().state;
    if (authState is! AuthAuthenticated) {
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Vous devez être connecté pour ajouter un produit')),
      );
      return;
    }

    try {
      String? oldImageUrl;
      if (_selectedImageBytes != null && widget.product != null) {
        oldImageUrl = widget.product?.imageUrl;
      }

      String? imageUrl;
      if (_selectedImageBytes != null) {
        imageUrl = await _storageService.uploadImage(
          bucket: 'products',
          imageBytes: _selectedImageBytes!,
          fileName: _selectedImageName ?? 'product.jpg',
        );
      }

      if (oldImageUrl != null && oldImageUrl != imageUrl) {
        await _storageService.deleteImage('products', oldImageUrl);
      }

      final produit = ProduitEntity(
        idProduit: widget.product?.idProduit ?? 0,
        nom: _nomController.text,
        description: _descriptionController.text.isNotEmpty ? _descriptionController.text : null,
        prix: double.parse(_prixController.text),
        stock: int.parse(_stockController.text),
        idCategorie: _selectedCategorieId,
        idVendeur: authState.user.id,
        imageUrl: imageUrl ?? widget.product?.imageUrl,
      );

      if (mounted) {
        if (widget.product == null) {
          context.read<VendeurBloc>().add(CreateProduit(produit));
        } else {
          context.read<VendeurBloc>().add(UpdateProduit(produit));
        }
        context.pop();
      }
    } on ArgumentError catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(e.message)),
        );
      }
    } catch (e) {
      final msg = e.toString().contains('Unauthorized') || e.toString().contains('401') || e.toString().contains('403')
          ? 'Action non autorisée. Vérifiez que le bucket "products" existe dans Supabase et que les politiques RLS sont appliquées.'
          : 'Erreur: $e';
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(msg)),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.product == null ? 'Ajouter Produit' : 'Modifier Produit')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              GestureDetector(
                onTap: _pickImage,
                child: Container(
                  height: 180,
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey[300]!),
                  ),
                  child: _selectedImageBytes != null
                      ? ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.memory(_selectedImageBytes!, fit: BoxFit.cover),
                        )
                      : widget.product?.imageUrl != null
                          ? ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Image.network(widget.product!.imageUrl!, fit: BoxFit.cover),
                            )
                          : const Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.add_photo_alternate_outlined, size: 48, color: Colors.grey),
                                SizedBox(height: 8),
                                Text('Ajouter une image', style: TextStyle(color: Colors.grey)),
                              ],
                            ),
                ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _nomController,
                decoration: const InputDecoration(labelText: 'Nom du produit *'),
                validator: (v) => v == null || v.isEmpty ? 'Requis' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _descriptionController,
                decoration: const InputDecoration(labelText: 'Description'),
                maxLines: 3,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _prixController,
                decoration: const InputDecoration(labelText: 'Prix (Ar) *'),
                keyboardType: TextInputType.number,
                validator: (v) => v == null || v.isEmpty ? 'Requis' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _stockController,
                decoration: const InputDecoration(labelText: 'Stock *'),
                keyboardType: TextInputType.number,
                validator: (v) => v == null || v.isEmpty ? 'Requis' : null,
              ),
              const SizedBox(height: 12),
              BlocBuilder<CategorieBloc, CategorieState>(
                builder: (context, state) {
                  if (state is CategorieLoaded) {
                    return DropdownButtonFormField<int>(
                      initialValue: _selectedCategorieId,
                      decoration: const InputDecoration(labelText: 'Catégorie'),
                      items: state.categories.map((c) => DropdownMenuItem(
                        value: c.idCategorie,
                        child: Text(c.nom),
                      )).toList(),
                      onChanged: (v) => setState(() => _selectedCategorieId = v),
                    );
                  }
                  return const SizedBox.shrink();
                },
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _isLoading ? null : _saveProduct,
                child: _isLoading
                    ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2))
                    : const Text('Enregistrer'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
