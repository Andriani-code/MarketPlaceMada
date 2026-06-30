import 'dart:typed_data';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:marketplacemada/core/app_export.dart';
import 'package:marketplacemada/core/services/image_picker_service.dart';
import 'package:marketplacemada/core/services/storage_service.dart';
import 'package:marketplacemada/core/di/injection_container.dart';
import 'package:marketplacemada/features/paiement/domain/entities/paiement_entity.dart';
import 'package:marketplacemada/features/paiement/presentation/bloc/paiement_bloc.dart';
import 'package:marketplacemada/features/paiement/presentation/bloc/paiement_event.dart';
import 'package:marketplacemada/features/paiement/presentation/bloc/paiement_state.dart';

class PaiementFlowScreen extends StatefulWidget {
  final int idCommande;
  final int idPaiement;
  final double montant;
  final String modePaiement;
  final String idVendeur;

  const PaiementFlowScreen({
    super.key,
    required this.idCommande,
    required this.idPaiement,
    required this.montant,
    required this.modePaiement,
    required this.idVendeur,
  });

  @override
  State<PaiementFlowScreen> createState() => _PaiementFlowScreenState();
}

class _PaiementFlowScreenState extends State<PaiementFlowScreen> {
  bool _preuveSoumise = false;
  Uint8List? _screenshotBytes;
  bool _isUploading = false;

  final _numeroCtrl = TextEditingController();
  final _refCtrl = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  final _imagePickerService = sl<ImagePickerService>();
  final _storageService = sl<StorageService>();

  @override
  void initState() {
    super.initState();
    // Charge le compte Mobile Money du vendeur
    if (widget.idVendeur.isNotEmpty) {
      context.read<PaiementBloc>().add(
            GetCompteMobileMoney(widget.idVendeur),
          );
    }
  }

  @override
  void dispose() {
    _numeroCtrl.dispose();
    _refCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickScreenshot() async {
    final bytes = await _imagePickerService.pickImageBytes();
    if (bytes != null) {
      setState(() => _screenshotBytes = bytes);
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundLight,
      body: SafeArea(
        child: BlocConsumer<PaiementBloc, PaiementState>(
          listener: (context, state) {
            if (state is PreuveSoumise) {
              setState(() => _preuveSoumise = true);
              showDialog(
                context: context,
                builder: (ctx) => AlertDialog(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  title: const Text(
                    'Preuve envoyée !',
                    style: TextStyle(fontWeight: FontWeight.w800),
                  ),
                  content: const Text(
                    'Votre preuve de paiement a été transmise au vendeur. '
                    'Vous recevrez une notification dès qu\'elle sera vérifiée.',
                    style: TextStyle(fontSize: 14),
                  ),
                  actions: [
                    ElevatedButton(
                      onPressed: () {
                        Navigator.pop(ctx);
                        context.pop();
                      },
                      child: const Text('OK'),
                    ),
                  ],
                ),
              );
            }
            if (state is PaiementError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.message)),
              );
            }
          },
          builder: (context, state) {
            return SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildAppBar(),
                  const SizedBox(height: 16),
                  _buildOrderInfoCard(),
                  const SizedBox(height: 20),
                  if (state is CompteMobileMoneyLoaded) ...[
                    _buildMobileMoneyCard(state.compte),
                    const SizedBox(height: 20),
                    _buildTransferInstructions(),
                  ] else if (state is PaiementLoading && !_preuveSoumise) ...[
                    const Center(child: CircularProgressIndicator()),
                  ],
                  const SizedBox(height: 20),
                  if (!_preuveSoumise) ...[
                    _buildSectionTitle('Envoyer la preuve de paiement'),
                    const SizedBox(height: 12),
                    _buildProofForm(),
                  ] else
                    _buildSuccessCard(),
                  const SizedBox(height: 24),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildAppBar() {
    return Row(
      children: [
        IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF1A1A1A), size: 22),
          onPressed: () => context.pop(),
        ),
        const Expanded(
          child: Text(
            'Paiement Mobile Money',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: Color(0xFF1A1A1A)),
          ),
        ),
      ],
    );
  }

  Widget _buildOrderInfoCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppTheme.primary, Color(0xFF1A3A1A)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Commande en attente de paiement',
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: Colors.white),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Commande #', style: TextStyle(fontSize: 12, color: Colors.white70)),
              Text(
                'CMD-${widget.idCommande.toString().padLeft(4, '0')}',
                style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: Colors.white),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Montant à payer', style: TextStyle(fontSize: 12, color: Colors.white70)),
              Text(
                '${_formatPrice(widget.montant)} Ar',
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: Colors.white),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMobileMoneyCard(CompteMobileMoneyEntity compte) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE8F5E8), width: 2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(10),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 40, height: 40,
                decoration: BoxDecoration(
                  color: const Color(0xFFE8F5E8),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Center(
                  child: Icon(Icons.phone_android, color: AppTheme.primary, size: 22),
                ),
              ),
              const SizedBox(width: 12),
              const Text('Compte du vendeur',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: Color(0xFF1A1A1A)),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _detailRow('Opérateur', compte.operateur),
          const SizedBox(height: 8),
          _detailRow('Numéro', compte.numero),
          const SizedBox(height: 8),
          _detailRow('Nom du compte', compte.nomProprietaire),
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFFFFF8E1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Row(
              children: [
                Icon(Icons.info_outline, color: Color(0xFFB8860B), size: 16),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Effectuez le transfert depuis votre application Mobile Money, '
                    'puis revenez soumettre la preuve ci-dessous.',
                    style: TextStyle(fontSize: 11, color: Color(0xFF8B6914), height: 1.3),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _detailRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(fontSize: 12, color: Color(0xFF888888))),
        Text(value,
          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: Color(0xFF1A1A1A)),
        ),
      ],
    );
  }

  Widget _buildTransferInstructions() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(color: Colors.black.withAlpha(8), blurRadius: 6, offset: const Offset(0, 2)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _stepRow(1, 'Ouvrez votre application MVola / Orange Money'),
          const SizedBox(height: 10),
          _stepRow(2, 'Effectuez un transfert vers le numéro du vendeur'),
          const SizedBox(height: 10),
          _stepRow(3, 'Utilisez le montant exact de ${_formatPrice(widget.montant)} Ar'),
          const SizedBox(height: 10),
          _stepRow(4, 'Revenez ici et remplissez le formulaire ci-dessous'),
        ],
      ),
    );
  }

  Widget _stepRow(int step, String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 24, height: 24,
          decoration: BoxDecoration(color: AppTheme.primary, shape: BoxShape.circle),
          child: Center(
            child: Text('$step',
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w800, color: Colors.white),
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(text,
            style: const TextStyle(fontSize: 12, color: Color(0xFF444444), height: 1.4),
          ),
        ),
      ],
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(title,
      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: Color(0xFF1A1A1A)),
    );
  }

  Widget _buildProofForm() {
    return Form(
      key: _formKey,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(color: Colors.black.withAlpha(10), blurRadius: 8, offset: const Offset(0, 2)),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Montant à payer',
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: Color(0xFF666666)),
            ),
            const SizedBox(height: 6),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                color: const Color(0xFFF0F0F0),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text('${_formatPrice(widget.montant)} Ar',
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: AppTheme.primary),
              ),
            ),
            const SizedBox(height: 14),
            GestureDetector(
              onTap: _pickScreenshot,
              child: Container(
                height: 120,
                decoration: BoxDecoration(
                  color: const Color(0xFFF8F8F8),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: _screenshotBytes != null ? AppTheme.primary : const Color(0xFFE0E0E0),
                    width: _screenshotBytes != null ? 2 : 1,
                  ),
                ),
                child: _screenshotBytes != null
                    ? Stack(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.memory(_screenshotBytes!, fit: BoxFit.cover, width: double.infinity),
                          ),
                          Positioned(
                            top: 4, right: 4,
                            child: GestureDetector(
                              onTap: () => setState(() => _screenshotBytes = null),
                              child: Container(
                                padding: const EdgeInsets.all(4),
                                decoration: const BoxDecoration(
                                  color: Colors.black54, shape: BoxShape.circle,
                                ),
                                child: const Icon(Icons.close, size: 14, color: Colors.white),
                              ),
                            ),
                          ),
                        ],
                      )
                    : const Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.camera_alt_outlined, size: 32, color: Color(0xFF999999)),
                          SizedBox(height: 6),
                          Text('Ajouter une capture d\'écran *',
                            style: TextStyle(fontSize: 12, color: Color(0xFF999999)),
                          ),
                        ],
                      ),
              ),
            ),
            const SizedBox(height: 14),
            _buildFormField(
              controller: _numeroCtrl,
              label: 'Numéro expéditeur *',
              hint: '+261 34 00 000 00',
              keyboardType: TextInputType.phone,
              validator: (v) => v == null || v.isEmpty ? 'Requis' : null,
            ),
            const SizedBox(height: 14),
            _buildFormField(
              controller: _refCtrl,
              label: 'Référence transaction *',
              hint: 'Ex: TRX123456',
              validator: (v) => v == null || v.isEmpty ? 'Requis' : null,
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _isUploading ? null : _submitPreuve,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: _isUploading
                    ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2))
                    : const Text('Envoyer la preuve', style: TextStyle(fontSize: 14)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFormField({
    required TextEditingController controller,
    required String label,
    String? hint,
    bool readOnly = false,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: Color(0xFF666666)),
        ),
        const SizedBox(height: 6),
        TextFormField(
          controller: controller,
          readOnly: readOnly,
          keyboardType: keyboardType,
          validator: validator,
          decoration: InputDecoration(
            hintText: hint,
            filled: true,
            fillColor: const Color(0xFFF8F8F8),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
            contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          ),
          style: const TextStyle(fontSize: 14),
        ),
      ],
    );
  }

  Widget _buildSuccessCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFFE8F5E8),
        borderRadius: BorderRadius.circular(16),
      ),
      child: const Column(
        children: [
          Icon(Icons.check_circle, color: AppTheme.primary, size: 48),
          SizedBox(height: 12),
          Text('Preuve envoyée avec succès !',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: Color(0xFF1A1A1A)),
          ),
          SizedBox(height: 8),
          Text('Le vendeur vérifiera votre paiement sous peu.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12, color: Color(0xFF666666)),
          ),
        ],
      ),
    );
  }

  Future<void> _submitPreuve() async {
    if (!_formKey.currentState!.validate()) return;
    if (_screenshotBytes == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Veuillez joindre une capture d\'écran du transfert')),
      );
      return;
    }

    setState(() => _isUploading = true);

    try {
      final captureUrl = await _storageService.uploadImage(
        bucket: 'payments',
        imageBytes: _screenshotBytes!,
        fileName: 'paiement_${widget.idPaiement}.jpg',
      );

      if (mounted) {
        context.read<PaiementBloc>().add(
              EnregistrerPreuve(
                idPaiement: widget.idPaiement,
                numeroExpediteur: _numeroCtrl.text.trim(),
                referenceTransaction: _refCtrl.text.trim(),
                captureUrl: captureUrl,
              ),
            );
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isUploading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Erreur lors de l\'upload: $e')),
        );
      }
    }
  }
}
