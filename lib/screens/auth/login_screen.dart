import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_colors.dart';
import '../../core/constants/app_routes.dart';
import '../../providers/auth_provider.dart';
import '../../providers/profile_provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _isRegisterMode = false;
  bool _isTamil = false;
  bool _obscurePassword = true;
  bool _obscureConfirm = true;

  late AnimationController _animController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 800));
    _fadeAnimation =
        CurvedAnimation(parent: _animController, curve: Curves.easeIn);
    _slideAnimation =
        Tween<Offset>(begin: const Offset(0, 0.2), end: Offset.zero).animate(
            CurvedAnimation(parent: _animController, curve: Curves.easeOut));
    _animController.forward();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _animController.dispose();
    super.dispose();
  }

  String _t(String en, String ta) => _isTamil ? ta : en;

  void _toggleMode() {
    setState(() {
      _isRegisterMode = !_isRegisterMode;
      _formKey.currentState?.reset();
      _nameController.clear();
      _passwordController.clear();
      _confirmPasswordController.clear();
    });
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    final authProvider = context.read<AuthProvider>();
    final email = _emailController.text.trim();
    final password = _passwordController.text;

    bool success;
    if (_isRegisterMode) {
      success = await authProvider.registerWithEmail(
          email, password, _nameController.text.trim());
    } else {
      success = await authProvider.signInWithEmail(email, password);
    }

    if (mounted) {
      if (success) {
        final profileProvider = context.read<ProfileProvider>();
        await profileProvider.loadProfile();
        if (mounted) {
          Navigator.pushReplacementNamed(
            context,
            profileProvider.isProfileComplete
                ? AppRoutes.home
                : AppRoutes.profileSetup,
          );
        }
      } else if (authProvider.errorMessage != null) {
        _showError(authProvider.errorMessage!);
        authProvider.clearError();
      }
    }
  }

  void _showError(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(msg),
      backgroundColor: AppColors.error,
      behavior: SnackBarBehavior.floating,
    ));
  }

  Future<void> _submitGoogle() async {
    final authProvider = context.read<AuthProvider>();
    final success = await authProvider.signInWithGoogle();

    if (mounted) {
      if (success) {
        final profileProvider = context.read<ProfileProvider>();
        await profileProvider.loadProfile();
        if (mounted) {
          Navigator.pushReplacementNamed(
            context,
            profileProvider.isProfileComplete
                ? AppRoutes.home
                : AppRoutes.profileSetup,
          );
        }
      } else if (authProvider.errorMessage != null) {
        _showError(authProvider.errorMessage!);
        authProvider.clearError();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: Stack(
        children: [
          // Gradient header
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: size.height * 0.36,
            child: Container(
              decoration: const BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(40),
                  bottomRight: Radius.circular(40),
                ),
              ),
            ),
          ),

          SafeArea(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  // Language toggle
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        _LanguageToggle(
                          isTamil: _isTamil,
                          onChanged: (val) => setState(() => _isTamil = val),
                        ),
                      ],
                    ),
                  ),

                  // Logo + title
                  FadeTransition(
                    opacity: _fadeAnimation,
                    child: Column(
                      children: [
                        const SizedBox(height: 6),
                        Container(
                          width: 76,
                          height: 76,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(22),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.15),
                                blurRadius: 15,
                                offset: const Offset(0, 8),
                              )
                            ],
                          ),
                          child: const Center(
                            child: Text('🏛️', style: TextStyle(fontSize: 38)),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'Ungal Thittam',
                          style: GoogleFonts.notoSans(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          'உங்கள் திட்டம்',
                          style: GoogleFonts.notoSansTamil(
                            fontSize: 15,
                            color: Colors.white.withOpacity(0.9),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Main card
                  SlideTransition(
                    position: _slideAnimation,
                    child: FadeTransition(
                      opacity: _fadeAnimation,
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 20),
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(24),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.primary.withOpacity(0.15),
                              blurRadius: 25,
                              offset: const Offset(0, 10),
                            ),
                          ],
                        ),
                        child: Form(
                          key: _formKey,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // ── Sign In / Register Tab Toggle ─────────────
                              Container(
                                decoration: BoxDecoration(
                                  color: AppColors.surface,
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                child: Row(
                                  children: [
                                    _TabButton(
                                      label: _t('Sign In', 'உள்நுழைக'),
                                      isActive: !_isRegisterMode,
                                      onTap: _isRegisterMode ? _toggleMode : null,
                                    ),
                                    _TabButton(
                                      label: _t('Register', 'பதிவு செய்க'),
                                      isActive: _isRegisterMode,
                                      onTap: !_isRegisterMode ? _toggleMode : null,
                                    ),
                                  ],
                                ),
                              ),

                              const SizedBox(height: 20),

                              Text(
                                _isRegisterMode
                                    ? _t('Create Account',
                                        'கணக்கு உருவாக்குக')
                                    : _t('Welcome Back!', 'மீண்டும் வரவேற்கிறோம்!'),
                                style: GoogleFonts.notoSans(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                _isRegisterMode
                                    ? _t(
                                        'Fill in your details to get started',
                                        'தொடங்க உங்கள் விவரங்களை நிரப்புங்கள்',
                                      )
                                    : _t(
                                        'Sign in to find schemes for you',
                                        'உங்களுக்கான திட்டங்களை கண்டறிய உள்நுழையுங்கள்',
                                      ),
                                style: GoogleFonts.notoSans(
                                  fontSize: 13,
                                  color: AppColors.textSecondary,
                                ),
                              ),

                              const SizedBox(height: 22),

                              // ── Name field (Register only) ─────────────────
                              if (_isRegisterMode) ...[
                                _FieldLabel(_t('Full Name', 'முழு பெயர்')),
                                const SizedBox(height: 8),
                                TextFormField(
                                  controller: _nameController,
                                  textCapitalization:
                                      TextCapitalization.words,
                                  style: GoogleFonts.notoSans(fontSize: 16),
                                  decoration: InputDecoration(
                                    hintText: _t(
                                        'Enter your full name',
                                        'முழு பெயர் உள்ளிடுக'),
                                    prefixIcon: const Icon(
                                        Icons.person_outline,
                                        color: AppColors.primary),
                                  ),
                                  validator: (v) {
                                    if (v == null || v.trim().isEmpty) {
                                      return _t('Enter your name',
                                          'பெயர் உள்ளிடுக');
                                    }
                                    return null;
                                  },
                                ),
                                const SizedBox(height: 16),
                              ],

                              // ── Email field ────────────────────────────────
                              _FieldLabel(
                                  _t('Gmail Address', 'ஜிமெயில் முகவரி')),
                              const SizedBox(height: 8),
                              TextFormField(
                                controller: _emailController,
                                keyboardType: TextInputType.emailAddress,
                                style: GoogleFonts.notoSans(fontSize: 16),
                                decoration: InputDecoration(
                                  hintText: 'example@gmail.com',
                                  prefixIcon: const Icon(
                                      Icons.email_outlined,
                                      color: AppColors.primary),
                                ),
                                validator: (v) {
                                  if (v == null || v.trim().isEmpty) {
                                    return _t('Enter your Gmail',
                                        'ஜிமெயில் உள்ளிடுக');
                                  }
                                  if (!v.trim().toLowerCase().endsWith('@gmail.com')) {
                                    return _t('Use a @gmail.com address',
                                        '@gmail.com முகவரி பயன்படுத்துக');
                                  }
                                  return null;
                                },
                              ),

                              const SizedBox(height: 16),

                              // ── Password field ─────────────────────────────
                              _FieldLabel(_t('Password', 'கடவுச்சொல்')),
                              const SizedBox(height: 8),
                              TextFormField(
                                controller: _passwordController,
                                obscureText: _obscurePassword,
                                style: GoogleFonts.notoSans(fontSize: 16),
                                decoration: InputDecoration(
                                  hintText: _t('Enter password',
                                      'கடவுச்சொல் உள்ளிடுக'),
                                  prefixIcon: const Icon(Icons.lock_outline,
                                      color: AppColors.primary),
                                  suffixIcon: IconButton(
                                    icon: Icon(
                                      _obscurePassword
                                          ? Icons.visibility_off_outlined
                                          : Icons.visibility_outlined,
                                      color: AppColors.textSecondary,
                                    ),
                                    onPressed: () => setState(() =>
                                        _obscurePassword = !_obscurePassword),
                                  ),
                                ),
                                validator: (v) {
                                  if (v == null || v.isEmpty) {
                                    return _t('Enter password',
                                        'கடவுச்சொல் உள்ளிடுக');
                                  }
                                  if (v.length < 6) {
                                    return _t(
                                        'Minimum 6 characters',
                                        'குறைந்தது 6 எழுத்துகள்');
                                  }
                                  return null;
                                },
                              ),

                              // ── Confirm Password (Register only) ───────────
                              if (_isRegisterMode) ...[
                                const SizedBox(height: 16),
                                _FieldLabel(_t(
                                    'Confirm Password', 'கடவுச்சொல் உறுதிப்படுத்துக')),
                                const SizedBox(height: 8),
                                TextFormField(
                                  controller: _confirmPasswordController,
                                  obscureText: _obscureConfirm,
                                  style: GoogleFonts.notoSans(fontSize: 16),
                                  decoration: InputDecoration(
                                    hintText: _t('Re-enter password',
                                        'கடவுச்சொல் மீண்டும் உள்ளிடுக'),
                                    prefixIcon: const Icon(
                                        Icons.lock_outline,
                                        color: AppColors.primary),
                                    suffixIcon: IconButton(
                                      icon: Icon(
                                        _obscureConfirm
                                            ? Icons.visibility_off_outlined
                                            : Icons.visibility_outlined,
                                        color: AppColors.textSecondary,
                                      ),
                                      onPressed: () => setState(() =>
                                          _obscureConfirm = !_obscureConfirm),
                                    ),
                                  ),
                                  validator: (v) {
                                    if (v == null || v.isEmpty) {
                                      return _t('Confirm your password',
                                          'கடவுச்சொல் உறுதிப்படுத்துக');
                                    }
                                    if (v != _passwordController.text) {
                                      return _t('Passwords do not match',
                                          'கடவுச்சொற்கள் பொருந்தவில்லை');
                                    }
                                    return null;
                                  },
                                ),
                              ],

                              const SizedBox(height: 28),

                              // ── Submit Button ──────────────────────────────
                              ElevatedButton(
                                onPressed:
                                    authProvider.isLoading ? null : _submit,
                                child: authProvider.isLoading
                                    ? const SizedBox(
                                        height: 22,
                                        width: 22,
                                        child: CircularProgressIndicator(
                                          color: Colors.white,
                                          strokeWidth: 2.5,
                                        ),
                                      )
                                    : Text(
                                        _isRegisterMode
                                            ? _t('Create Account',
                                                'கணக்கு உருவாக்குக')
                                            : _t('Sign In', 'உள்நுழைக'),
                                        style: GoogleFonts.notoSans(
                                          fontSize: 17,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                              ),

                              const SizedBox(height: 18),

                              // ── Divider OR ───────────────────────────────
                              Row(
                                children: [
                                  const Expanded(
                                      child: Divider(color: AppColors.border)),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 12),
                                    child: Text(
                                      _t('OR', 'அல்லது'),
                                      style: GoogleFonts.notoSans(
                                        fontSize: 13,
                                        color: AppColors.textHint,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                  const Expanded(
                                      child: Divider(color: AppColors.border)),
                                ],
                              ),

                              const SizedBox(height: 18),

                              // ── Google Sign-In Button ──────────────────
                              OutlinedButton(
                                onPressed: authProvider.isLoading ? null : _submitGoogle,
                                style: OutlinedButton.styleFrom(
                                  minimumSize: const Size.fromHeight(52),
                                  side: const BorderSide(color: AppColors.border),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                  backgroundColor: Colors.white,
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.all(4),
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        shape: BoxShape.circle,
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.black.withOpacity(0.06),
                                            blurRadius: 4,
                                          )
                                        ],
                                      ),
                                      child: const Text('🌐',
                                          style: TextStyle(fontSize: 18)),
                                    ),
                                    const SizedBox(width: 10),
                                    Text(
                                      _t('Continue with Google',
                                          'கூகிள் மூலம் தொடர்க'),
                                      style: GoogleFonts.notoSans(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.textPrimary,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              const SizedBox(height: 20),

                              // ── Toggle hint ────────────────────────────────
                              Center(
                                child: GestureDetector(
                                  onTap: _toggleMode,
                                  child: RichText(
                                    text: TextSpan(
                                      style: GoogleFonts.notoSans(
                                          fontSize: 14,
                                          color: AppColors.textSecondary),
                                      children: [
                                        TextSpan(
                                          text: _isRegisterMode
                                              ? _t('Already have an account? ',
                                                  'ஏற்கனவே கணக்கு உள்ளதா? ')
                                              : _t("Don't have an account? ",
                                                  'கணக்கு இல்லையா? '),
                                        ),
                                        TextSpan(
                                          text: _isRegisterMode
                                              ? _t('Sign In', 'உள்நுழைக')
                                              : _t('Register', 'பதிவு செய்க'),
                                          style: GoogleFonts.notoSans(
                                            color: AppColors.primary,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 14,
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
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Schemes badge
                  FadeTransition(
                    opacity: _fadeAnimation,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 10),
                      decoration: BoxDecoration(
                        color: AppColors.secondary.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(
                            color: AppColors.secondary.withOpacity(0.3)),
                      ),
                      child: Text(
                        _t('🏛️  50+ Government Schemes Available',
                            '🏛️  50+ அரசு திட்டங்கள் கிடைக்கின்றன'),
                        style: GoogleFonts.notoSans(
                          color: AppColors.secondary,
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Helpers ──────────────────────────────────────────────────────────────────

class _FieldLabel extends StatelessWidget {
  final String text;
  const _FieldLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: GoogleFonts.notoSans(
        fontSize: 15,
        fontWeight: FontWeight.w600,
        color: AppColors.textPrimary,
      ),
    );
  }
}

class _TabButton extends StatelessWidget {
  final String label;
  final bool isActive;
  final VoidCallback? onTap;

  const _TabButton(
      {required this.label, required this.isActive, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          margin: const EdgeInsets.all(4),
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: isActive ? AppColors.primary : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: GoogleFonts.notoSans(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: isActive ? Colors.white : AppColors.textSecondary,
            ),
          ),
        ),
      ),
    );
  }
}

class _LanguageToggle extends StatelessWidget {
  final bool isTamil;
  final ValueChanged<bool> onChanged;

  const _LanguageToggle({required this.isTamil, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onChanged(!isTamil),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.25),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.white.withOpacity(0.5)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              isTamil ? 'EN' : 'தமிழ்',
              style: GoogleFonts.notoSans(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w600),
            ),
            const SizedBox(width: 4),
            const Icon(Icons.language, color: Colors.white, size: 16),
          ],
        ),
      ),
    );
  }
}
