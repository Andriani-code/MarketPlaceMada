import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:marketplacemada/core/app_export.dart';
import 'package:marketplacemada/app/router/app_router.dart';
import 'package:marketplacemada/features/avis/presentation/bloc/avis_bloc.dart';
import 'package:marketplacemada/features/avis/presentation/bloc/avis_event.dart';
import 'package:marketplacemada/features/avis/presentation/bloc/avis_state.dart';
import 'package:marketplacemada/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:marketplacemada/features/auth/presentation/bloc/auth_state.dart';

class AvisFormScreen extends StatefulWidget {
  final int idProduit;
  final String nomProduit;

  const AvisFormScreen({
    super.key,
    required this.idProduit,
    required this.nomProduit,
  });

  @override
  State<AvisFormScreen> createState() => _AvisFormScreenState();
}

class _AvisFormScreenState extends State<AvisFormScreen> {
  int _note = 5;
  final _commentaireCtrl = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _commentaireCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundLight,
      appBar: AppBar(
        title: const Text('Donner mon avis'),
      ),
      body: BlocListener<AvisBloc, AvisState>(
        listener: (context, state) {
          if (state is AvisAdded) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Votre avis a été publié !')),
            );
            context.pop();
          }
          if (state is AvisError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
          }
        },
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.nomProduit,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF1A1A1A),
                  ),
                ),
                const SizedBox(height: 24),
                const Text(
                  'Votre note',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF444444),
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(5, (i) {
                    final starIndex = i + 1;
                    return GestureDetector(
                      onTap: () => setState(() => _note = starIndex),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        child: Icon(
                          starIndex <= _note
                              ? Icons.star_rounded
                              : Icons.star_outline_rounded,
                          size: 40,
                          color: starIndex <= _note
                              ? AppTheme.accent
                              : Colors.grey.shade300,
                        ),
                      ),
                    );
                  }),
                ),
                const SizedBox(height: 24),
                TextFormField(
                  controller: _commentaireCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Votre commentaire (optionnel)',
                    alignLabelWithHint: true,
                    border: OutlineInputBorder(),
                  ),
                  maxLines: 5,
                  maxLength: 500,
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: BlocBuilder<AvisBloc, AvisState>(
                    builder: (context, state) {
                      final isLoading = state is AvisLoading;
                      return ElevatedButton(
                        onPressed: isLoading ? null : _submitAvis,
                        child: isLoading
                            ? const SizedBox(
                                height: 20,
                                width: 20,
                                child: CircularProgressIndicator(strokeWidth: 2),
                              )
                            : const Text('Publier mon avis'),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _submitAvis() {
    if (!_formKey.currentState!.validate()) return;

    final authState = context.read<AuthBloc>().state;
    if (authState is! AuthAuthenticated) {
      context.push(AppRoutes.loginScreen);
      return;
    }

    context.read<AvisBloc>().add(AddAvis(
      note: _note,
      commentaire: _commentaireCtrl.text.trim().isEmpty
          ? null
          : _commentaireCtrl.text.trim(),
      idClient: authState.user.id,
      idProduit: widget.idProduit,
    ));
  }
}
