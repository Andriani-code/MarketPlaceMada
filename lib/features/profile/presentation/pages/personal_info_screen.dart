import 'dart:typed_data';
import 'package:marketplacemada/core/app_export.dart';
import 'package:marketplacemada/core/services/image_picker_service.dart';
import 'package:marketplacemada/core/services/storage_service.dart';
import 'package:marketplacemada/core/di/injection_container.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:marketplacemada/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:marketplacemada/features/auth/presentation/bloc/auth_event.dart';
import 'package:marketplacemada/features/auth/presentation/bloc/auth_state.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart' as supabase;

class PersonalInfoScreen extends StatefulWidget {
  const PersonalInfoScreen({super.key});

  @override
  State<PersonalInfoScreen> createState() => _PersonalInfoScreenState();
}

class _PersonalInfoScreenState extends State<PersonalInfoScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nomController = TextEditingController();
  final _prenomController = TextEditingController();
  final _emailController = TextEditingController();
  final _telephoneController = TextEditingController();
  final _adresseController = TextEditingController();
  bool _isEditing = false;
  Uint8List? _selectedImageBytes;
  bool _isUploading = false;

  final _imagePickerService = sl<ImagePickerService>();
  final _storageService = sl<StorageService>();

  @override
  void initState() {
    super.initState();
    final authState = context.read<AuthBloc>().state;
    if (authState is AuthAuthenticated) {
      final user = authState.user;
      _nomController.text = user.nom;
      _prenomController.text = user.prenom;
      _emailController.text = user.email;
      _telephoneController.text = user.telephone ?? '';
      _adresseController.text = ''; // adresse non stockée dans l'entity
    }
  }

  @override
  void dispose() {
    _nomController.dispose();
    _prenomController.dispose();
    _emailController.dispose();
    _telephoneController.dispose();
    _adresseController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final bytes = await _imagePickerService.pickImageBytes();
    if (bytes != null) {
      setState(() => _selectedImageBytes = bytes);
    }
  }

  Future<void> _saveProfile() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isUploading = true);

    final authState = context.read<AuthBloc>().state;
    if (authState is! AuthAuthenticated) {
      setState(() => _isUploading = false);
      return;
    }

    try {
      String? oldPhotoUrl = authState.user.photoUrl;

      String? photoUrl;
      if (_selectedImageBytes != null) {
        photoUrl = await _storageService.uploadImage(
          bucket: 'profiles',
          imageBytes: _selectedImageBytes!,
          fileName: 'profile_${authState.user.id}.jpg',
        );
      }

      if (oldPhotoUrl != null && photoUrl != null && oldPhotoUrl != photoUrl) {
        await _storageService.deleteImage('profiles', oldPhotoUrl);
      }

      final supabaseClient = sl.get<supabase.SupabaseClient>();
      final updates = <String, dynamic>{
        'nom': _nomController.text.trim(),
        'prenom': _prenomController.text.trim(),
        if (_telephoneController.text.trim().isNotEmpty) 'telephone': _telephoneController.text.trim(),
        if (photoUrl != null) 'photo_profil': photoUrl,
      };
      await supabaseClient.from('utilisateurs').update(updates).eq('id', authState.user.id);

      if (mounted) {
        context.read<AuthBloc>().add(SyncAuthSessionEvent());
        setState(() {
          _isEditing = false;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Profil mis à jour')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Erreur: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _isUploading = false);
    }
  }

  String? _getPhotoUrl() {
    if (_selectedImageBytes != null) return null;
    final authState = context.read<AuthBloc>().state;
    if (authState is AuthAuthenticated) {
      return authState.user.photoUrl;
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundLight,
      body: SafeArea(
        child: Column(
          children: [
            _buildAppBar(),
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.all(16),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildAvatarSection(),
                      const SizedBox(height: 24),
                      _buildSectionTitle('Informations personnelles'),
                      const SizedBox(height: 12),
                      _buildField(
                        label: 'Nom',
                        controller: _nomController,
                        iconName: 'badge',
                        enabled: _isEditing,
                      ),
                      const SizedBox(height: 14),
                      _buildField(
                        label: 'Prénom',
                        controller: _prenomController,
                        iconName: 'badge',
                        enabled: _isEditing,
                      ),
                      const SizedBox(height: 14),
                      _buildField(
                        label: 'Adresse e-mail',
                        controller: _emailController,
                        iconName: 'email',
                        keyboardType: TextInputType.emailAddress,
                        enabled: false,
                      ),
                      const SizedBox(height: 14),
                      _buildField(
                        label: 'Téléphone',
                        controller: _telephoneController,
                        iconName: 'phone',
                        keyboardType: TextInputType.phone,
                        enabled: _isEditing,
                      ),
                      const SizedBox(height: 14),
                      _buildField(
                        label: 'Adresse',
                        controller: _adresseController,
                        iconName: 'location_on',
                        maxLines: 2,
                        enabled: _isEditing,
                      ),
                      const SizedBox(height: 24),
                      if (_isEditing) ...[
                        Row(
                          children: [
                            Expanded(
                              child: OutlinedButton(
                                onPressed: () => setState(() => _isEditing = false),
                                style: OutlinedButton.styleFrom(
                                  padding: const EdgeInsets.symmetric(vertical: 16),
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                  side: const BorderSide(color: Color(0xFFCCCCCC)),
                                ),
                                child: const Text(
                                  'Annuler',
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w700,
                                    color: Color(0xFF666666),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: ElevatedButton(
                                onPressed: _isUploading ? null : _saveProfile,
                                child: _isUploading
                                    ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2))
                                    : const Text('Enregistrer'),
                              ),
                            ),
                          ],
                        ),
                      ] else
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            onPressed: () => setState(() => _isEditing = true),
                            icon: const Icon(Icons.edit, size: 18),
                            label: const Text('Modifier mes informations'),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(4, 8, 16, 8),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back, color: Color(0xFF1A1A1A), size: 22),
            onPressed: () => context.pop(),
          ),
          const Expanded(
            child: Text(
              'Informations personnelles',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: Color(0xFF1A1A1A)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAvatarSection() {
    final photoUrl = _getPhotoUrl();

    return Center(
      child: Column(
        children: [
          GestureDetector(
            onTap: _isEditing ? _pickImage : null,
            child: Stack(
              children: [
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: AppTheme.primaryContainer,
                    shape: BoxShape.circle,
                    border: Border.all(color: AppTheme.primary.withAlpha(77), width: 3),
                  ),
                  child: ClipOval(
                    child: _selectedImageBytes != null
                        ? Image.memory(_selectedImageBytes!, fit: BoxFit.cover)
                        : photoUrl != null
                            ? CustomImageWidget(
                                imageUrl: photoUrl,
                                width: 80,
                                height: 80,
                                fit: BoxFit.cover,
                              )
                            : Center(
                                child: CustomIconWidget(
                                  iconName: 'person',
                                  color: AppTheme.primary,
                                  size: 44,
                                ),
                              ),
                  ),
                ),
                if (_isEditing)
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(
                        color: AppTheme.primary,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.camera_alt, size: 16, color: Colors.white),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          if (_isEditing)
            GestureDetector(
              onTap: _pickImage,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: AppTheme.primaryContainer,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.camera_alt, size: 16, color: AppTheme.primary),
                    SizedBox(width: 6),
                    Text(
                      'Changer la photo',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.primary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w800,
        color: Color(0xFF1A1A1A),
      ),
    );
  }

  Widget _buildField({
    required String label,
    required TextEditingController controller,
    required String iconName,
    bool enabled = true,
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE8E8E8)),
      ),
      child: TextFormField(
        controller: controller,
        enabled: enabled,
        keyboardType: keyboardType,
        maxLines: maxLines,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: enabled ? const Color(0xFF1A1A1A) : const Color(0xFF888888),
        ),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: Color(0xFF888888),
          ),
          border: InputBorder.none,
          filled: false,
          contentPadding: const EdgeInsets.symmetric(vertical: 12),
        ),
      ),
    );
  }
}
