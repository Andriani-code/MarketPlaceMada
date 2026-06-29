import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:marketplacemada/core/app_export.dart';
import 'package:marketplacemada/app/router/app_router.dart';
import 'package:marketplacemada/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:marketplacemada/features/auth/presentation/bloc/auth_event.dart';
import 'package:marketplacemada/features/auth/presentation/bloc/auth_state.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> with TickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _nomController = TextEditingController();
  final _prenomController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _nomBoutiqueController = TextEditingController();
  final _descriptionController = TextEditingController();
  String _selectedRole = 'CLIENT';
  bool _obscurePassword = true;
  bool _obscureConfirm = true;

  late AnimationController _animController;
  late Animation<double> _fadeAnim;
  late Animation<Offset> _slideAnim;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _fadeAnim = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animController, curve: Curves.easeOut),
    );
    _slideAnim = Tween<Offset>(
      begin: const Offset(0, 0.06),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _animController, curve: Curves.easeOutCubic));
    _animController.forward();
  }

  @override
  void dispose() {
    _animController.dispose();
    _nomController.dispose();
    _prenomController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _nomBoutiqueController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _handleSignup() {
    if (!_formKey.currentState!.validate()) return;
    if (_passwordController.text != _confirmPasswordController.text) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Les mots de passe ne correspondent pas.'),
          backgroundColor: AppTheme.error,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          margin: const EdgeInsets.all(16),
        ),
      );
      return;
    }

    final isVendeur = _selectedRole == 'VENDEUR';

    context.read<AuthBloc>().add(
      SignupEvent(
        email: _emailController.text.trim(),
        password: _passwordController.text,
        nom: _nomController.text.trim(),
        prenom: _prenomController.text.trim(),
        role: _selectedRole,
        nomBoutique: isVendeur ? _nomBoutiqueController.text.trim() : null,
        description: isVendeur ? _descriptionController.text.trim() : null,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthAuthenticated) {
          context.pushReplacement(AppRoutes.homeScreen);
        } else if (state is AuthError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: AppTheme.error,
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              margin: const EdgeInsets.all(16),
            ),
          );
        }
      },
      builder: (context, state) {
        final isLoading = state is AuthLoading;

        return Scaffold(
          backgroundColor: Colors.white,
          body: SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
                child: FadeTransition(
                  opacity: _fadeAnim,
                  child: SlideTransition(
                    position: _slideAnim,
                    child: Form(
                      key: _formKey,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const SizedBox(height: 8),
                          Center(
                            child: GestureDetector(
                              onTap: () => context.go(AppRoutes.homeScreen),
                              child: CustomImageWidget(
                                imageUrl: 'assets/logos/logo.png',
                                height: 70,
                                width: 70,
                                fit: BoxFit.contain,
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                          const Text(
                            'Créer un compte',
                            textAlign: TextAlign.center,
                            style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: Color(0xFF1A1A1A)),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Rejoignez MarketplaceMada et découvrez\\nl\'artisanat malgache.',
                            textAlign: TextAlign.center,
                            style: TextStyle(fontSize: 14, color: Colors.grey.shade600, height: 1.4),
                          ),
                          const SizedBox(height: 24),

                          // === SÉLECTEUR DE RÔLE ===
                          _buildRoleSelector(),
                          const SizedBox(height: 20),

                          _buildField(label: 'Nom', controller: _nomController, icon: Icons.badge_outlined),
                          const SizedBox(height: 12),
                          _buildField(label: 'Prénom', controller: _prenomController, icon: Icons.badge_outlined),
                          const SizedBox(height: 12),
                          _buildField(label: 'Email', controller: _emailController, icon: Icons.mail_outline_rounded, keyboardType: TextInputType.emailAddress),
                          const SizedBox(height: 12),

                          // === CHAMPS VENDEUR CONDITIONNELS ===
                          if (_selectedRole == 'VENDEUR') ...[
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: const Color(0xFFFFF8E1),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: const Color(0xFFFFE082)),
                              ),
                              child: Row(
                                children: [
                                  const Icon(Icons.store, color: Color(0xFFF5A623), size: 20),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      'Informations de votre boutique',
                                      style: TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w700,
                                        color: const Color(0xFF795548),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 12),
                            _buildField(
                              label: 'Nom de la boutique *',
                              controller: _nomBoutiqueController,
                              icon: Icons.storefront_outlined,
                              validator: (v) {
                                if (_selectedRole == 'VENDEUR' && (v == null || v.trim().isEmpty)) {
                                  return 'Le nom de la boutique est requis';
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 12),
                            _buildField(
                              label: 'Description de la boutique',
                              controller: _descriptionController,
                              icon: Icons.description_outlined,
                              maxLines: 3,
                              validator: null,
                            ),
                            const SizedBox(height: 12),
                          ],

                          _buildPasswordField(label: 'Mot de passe', controller: _passwordController, obscure: _obscurePassword, onToggle: () => setState(() => _obscurePassword = !_obscurePassword)),
                          const SizedBox(height: 12),
                          _buildPasswordField(label: 'Confirmer le mot de passe', controller: _confirmPasswordController, obscure: _obscureConfirm, onToggle: () => setState(() => _obscureConfirm = !_obscureConfirm)),
                          const SizedBox(height: 24),
                          SizedBox(
                            height: 52,
                            child: ElevatedButton(
                              onPressed: isLoading ? null : _handleSignup,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppTheme.primary,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                              ),
                              child: isLoading
                                  ? const CircularProgressIndicator(color: Colors.white)
                                  : Text(
                                      _selectedRole == 'VENDEUR'
                                          ? "S'inscrire en tant que vendeur"
                                          : "S'inscrire",
                                      style: const TextStyle(fontSize: 16, color: Colors.white),
                                    ),
                            ),
                          ),
                          const SizedBox(height: 20),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text('Déjà un compte ? ', style: TextStyle(fontSize: 14, color: Colors.grey.shade600)),
                              GestureDetector(
                                onTap: () => context.go(AppRoutes.loginScreen),
                                child: const Text('Se connecter', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppTheme.primary)),
                              ),
                            ],
                          ),
                          const SizedBox(height: 32),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildRoleSelector() {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () => setState(() => _selectedRole = 'CLIENT'),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(vertical: 14),
                decoration: BoxDecoration(
                  color: _selectedRole == 'CLIENT' ? Colors.white : Colors.transparent,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: _selectedRole == 'CLIENT'
                      ? [BoxShadow(color: Colors.black.withAlpha(15), blurRadius: 8, offset: const Offset(0, 2))]
                      : [],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.person_outline,
                      size: 20,
                      color: _selectedRole == 'CLIENT' ? AppTheme.primary : const Color(0xFF888888),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      'Client',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: _selectedRole == 'CLIENT' ? FontWeight.w800 : FontWeight.w600,
                        color: _selectedRole == 'CLIENT' ? AppTheme.primary : const Color(0xFF888888),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Expanded(
            child: GestureDetector(
              onTap: () => setState(() => _selectedRole = 'VENDEUR'),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(vertical: 14),
                decoration: BoxDecoration(
                  color: _selectedRole == 'VENDEUR' ? Colors.white : Colors.transparent,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: _selectedRole == 'VENDEUR'
                      ? [BoxShadow(color: Colors.black.withAlpha(15), blurRadius: 8, offset: const Offset(0, 2))]
                      : [],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.storefront_outlined,
                      size: 20,
                      color: _selectedRole == 'VENDEUR' ? const Color(0xFFF5A623) : const Color(0xFF888888),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      'Vendeur',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: _selectedRole == 'VENDEUR' ? FontWeight.w800 : FontWeight.w600,
                        color: _selectedRole == 'VENDEUR' ? const Color(0xFFF5A623) : const Color(0xFF888888),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildField({
    required String label,
    required TextEditingController controller,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: Colors.grey.shade400, size: 20),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: Colors.grey.shade300)),
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      ),
      validator: validator ?? ((v) => (v == null || v.trim().isEmpty) ? 'Ce champ est requis' : null),
    );
  }

  Widget _buildPasswordField({
    required String label,
    required TextEditingController controller,
    required bool obscure,
    required VoidCallback onToggle,
  }) {
    return TextFormField(
      controller: controller,
      obscureText: obscure,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(Icons.lock_outline_rounded, color: Colors.grey.shade400, size: 20),
        suffixIcon: IconButton(
          icon: Icon(obscure ? Icons.visibility_off_outlined : Icons.visibility_outlined, color: Colors.grey.shade400, size: 20),
          onPressed: onToggle,
        ),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: Colors.grey.shade300)),
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      ),
      validator: (v) {
        if (v == null || v.length < 6) return 'Minimum 6 caractères';
        return null;
      },
    );
  }
}
