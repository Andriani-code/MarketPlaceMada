import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:marketplacemada/features/produits/domain/entities/produit_entity.dart';
import 'package:marketplacemada/features/vendeur/presentation/bloc/vendeur_bloc.dart';
import 'package:marketplacemada/features/vendeur/presentation/bloc/vendeur_event.dart';
import 'package:marketplacemada/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:marketplacemada/features/auth/presentation/bloc/auth_state.dart';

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

  @override
  void initState() {
    super.initState();
    _nomController = TextEditingController(text: widget.product?.nom ?? '');
    _prixController = TextEditingController(text: widget.product?.prix.toString() ?? '');
    _stockController = TextEditingController(text: widget.product?.stock.toString() ?? '');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.product == null ? 'Ajouter Produit' : 'Modifier Produit')),
      body: Form(
        key: _formKey,
        child: Column(
          children: [
            TextFormField(controller: _nomController, decoration: const InputDecoration(labelText: 'Nom')),
            TextFormField(controller: _prixController, decoration: const InputDecoration(labelText: 'Prix')),
            TextFormField(controller: _stockController, decoration: const InputDecoration(labelText: 'Stock')),
            ElevatedButton(
              onPressed: () {
                final authState = context.read<AuthBloc>().state;
                if (authState is AuthAuthenticated) {
                  final newProduct = ProduitEntity(
                    idProduit: widget.product?.idProduit ?? 0,
                    nom: _nomController.text,
                    prix: double.parse(_prixController.text),
                    stock: int.parse(_stockController.text),
                    idVendeur: authState.user.id,
                  );
                  if (widget.product == null) {
                    context.read<VendeurBloc>().add(CreateProduit(newProduct));
                  } else {
                    context.read<VendeurBloc>().add(UpdateProduit(newProduct));
                  }
                  context.pop();
                }
              },
              child: const Text('Enregistrer'),
            ),
          ],
        ),
      ),
    );
  }
}
