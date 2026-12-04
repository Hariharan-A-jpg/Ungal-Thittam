import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/constants/app_dropdown_data.dart';
import '../../core/theme/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../core/constants/app_routes.dart';
import '../../providers/profile_provider.dart';
import '../../services/local_storage_service.dart';

class ProfileSetupScreen extends StatefulWidget {
  const ProfileSetupScreen({super.key});

  @override
  State<ProfileSetupScreen> createState() => _ProfileSetupScreenState();
}

class _ProfileSetupScreenState extends State<ProfileSetupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _ageController = TextEditingController();
  final _incomeController = TextEditingController();

  String? _selectedGender;
  String? _selectedDistrict;
  String? _selectedOccupation;
  String? _selectedCaste;
  bool _isTamil = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final profileProvider = context.read<ProfileProvider>();
      final profile = profileProvider.profile;
      if (profile != null && profile.name.isNotEmpty) {
        _nameController.text = profile.name;
        if (profile.age > 0) _ageController.text = profile.age.toString();
        if (profile.annualIncome > 0) {
          _incomeController.text = profile.annualIncome.toString();
        }
        setState(() {
          if (profile.gender.isNotEmpty) {
            _selectedGender = AppDropdownData.normalizeGender(profile.gender);
          }
          if (profile.district.isNotEmpty) {
            _selectedDistrict = AppDropdownData.normalizeDistrict(profile.district);
          }
          if (profile.occupation.isNotEmpty) {
            _selectedOccupation = AppDropdownData.normalizeOccupation(profile.occupation);
          }
          if (profile.casteCategory.isNotEmpty) {
            _selectedCaste = AppDropdownData.normalizeCaste(profile.casteCategory);
          }
        });
      } else {
        final email = await LocalStorageService().getEmail();
        if (email != null) {
          final regName = await LocalStorageService().getRegisteredName(email);
          if (regName != null && regName.isNotEmpty) {
            _nameController.text = regName;
          }
        }
      }
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _ageController.dispose();
    _incomeController.dispose();
    super.dispose();
  }

  String _t(String en, String ta) => _isTamil ? ta : en;

  Future<void> _saveProfile() async {
    if (!_formKey.currentState!.validate()) return;
    if (_selectedGender == null ||
        _selectedDistrict == null ||
        _selectedOccupation == null ||
        _selectedCaste == null) {
      _showError(_t(
        'Please select all options',
        'அனைத்து விருப்பங்களையும் தேர்ந்தெடுக்கவும்',
      ));
      return;
    }

    final profileProvider = context.read<ProfileProvider>();
    final success = await profileProvider.saveProfile(
      name: _nameController.text.trim(),
      age: int.parse(_ageController.text.trim()),
      gender: _selectedGender!,
      district: _selectedDistrict!,
      occupation: _selectedOccupation!,
      annualIncome: int.parse(_incomeController.text.trim()),
      casteCategory: _selectedCaste!,
    );

    if (mounted) {
      if (success) {
        Navigator.pushReplacementNamed(context, AppRoutes.home);
      } else {
        _showError(AppStrings.error);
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

  @override
  Widget build(BuildContext context) {
    final profileProvider = context.watch<ProfileProvider>();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 160,
            pinned: true,
            backgroundColor: AppColors.primary,
            leading: const SizedBox.shrink(),
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(
                  gradient: AppColors.primaryGradient,
                ),
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  _t(AppStrings.profileSetup,
                                      'சுயவிவரம் பூர்த்தி செய்க'),
                                  style: GoogleFonts.notoSans(
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                                Text(
                                  _t(
                                    'Helps us find schemes for you',
                                    'உங்களுக்கு திட்டங்கள் கண்டறிய உதவும்',
                                  ),
                                  style: GoogleFonts.notoSans(
                                    fontSize: 13,
                                    color: Colors.white.withOpacity(0.85),
                                  ),
                                ),
                              ],
                            ),
                            _LanguageSwitcher(
                              isTamil: _isTamil,
                              onChanged: (v) => setState(() => _isTamil = v),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildSectionHeader('👤', _t('Personal Info', 'தனிப்பட்ட தகவல்')),
                    const SizedBox(height: 12),

                    // Name
                    _buildLabel(_t(AppStrings.name, AppStrings.nameTamil)),
                    const SizedBox(height: 6),
                    TextFormField(
                      controller: _nameController,
                      style: GoogleFonts.notoSans(fontSize: 17),
                      decoration: InputDecoration(
                        hintText: _t('Enter your full name', 'உங்கள் முழு பெயர்'),
                        prefixIcon: const Icon(Icons.person_outline,
                            color: AppColors.primary),
                      ),
                      validator: (v) => v == null || v.isEmpty
                          ? _t('Please enter name', 'பெயர் உள்ளிடுக')
                          : null,
                    ),
                    const SizedBox(height: 16),

                    // Age
                    _buildLabel(_t(AppStrings.age, AppStrings.ageTamil)),
                    const SizedBox(height: 6),
                    TextFormField(
                      controller: _ageController,
                      keyboardType: TextInputType.number,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      style: GoogleFonts.notoSans(fontSize: 17),
                      decoration: InputDecoration(
                        hintText: _t('e.g. 25', 'உ.ம். 25'),
                        prefixIcon: const Icon(Icons.cake_outlined,
                            color: AppColors.primary),
                        suffixText: _t('years', 'ஆண்டுகள்'),
                      ),
                      validator: (v) {
                        if (v == null || v.isEmpty) {
                          return _t('Please enter age', 'வயது உள்ளிடுக');
                        }
                        final age = int.tryParse(v);
                        if (age == null || age < 1 || age > 120) {
                          return _t('Enter valid age', 'சரியான வயது உள்ளிடுக');
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),

                    // Gender
                    _buildLabel(_t(AppStrings.gender, AppStrings.genderTamil)),
                    const SizedBox(height: 8),
                    _buildGenderSelector(),

                    const SizedBox(height: 24),
                    _buildSectionHeader('📍', _t('Location & Occupation', 'இடம் மற்றும் தொழில்')),
                    const SizedBox(height: 12),

                    // District
                    _buildLabel(_t(AppStrings.district, AppStrings.districtTamil)),
                    const SizedBox(height: 6),
                    _buildDropdown(
                      hint: _t('Select district', 'மாவட்டம் தேர்ந்தெடுக்கவும்'),
                      value: _selectedDistrict,
                      items: AppDropdownData.districts,
                      normalizer: AppDropdownData.normalizeDistrict,
                      icon: Icons.location_on_outlined,
                      onChanged: (v) => setState(() => _selectedDistrict = v),
                    ),
                    const SizedBox(height: 16),

                    // Occupation
                    _buildLabel(_t(AppStrings.occupation, AppStrings.occupationTamil)),
                    const SizedBox(height: 6),
                    _buildDropdown(
                      hint: _t('Select occupation', 'தொழில் தேர்ந்தெடுக்கவும்'),
                      value: _selectedOccupation,
                      items: AppDropdownData.occupations,
                      normalizer: AppDropdownData.normalizeOccupation,
                      icon: Icons.work_outline,
                      onChanged: (v) => setState(() => _selectedOccupation = v),
                    ),

                    const SizedBox(height: 24),
                    _buildSectionHeader('💰', _t('Financial Details', 'நிதி விவரங்கள்')),
                    const SizedBox(height: 12),

                    // Annual Income
                    _buildLabel(_t(AppStrings.annualIncome, AppStrings.annualIncomeTamil)),
                    const SizedBox(height: 6),
                    TextFormField(
                      controller: _incomeController,
                      keyboardType: TextInputType.number,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      style: GoogleFonts.notoSans(fontSize: 17),
                      decoration: InputDecoration(
                        hintText: _t('e.g. 120000', 'உ.ம். 120000'),
                        prefixIcon: const Icon(Icons.currency_rupee,
                            color: AppColors.primary),
                        suffixText: _t('per year', 'ஆண்டுக்கு'),
                      ),
                      validator: (v) {
                        if (v == null || v.isEmpty) {
                          return _t('Enter annual income', 'ஆண்டு வருமானம் உள்ளிடுக');
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),

                    // Caste Category
                    _buildLabel(_t(AppStrings.casteCategory, AppStrings.casteCategoryTamil)),
                    const SizedBox(height: 6),
                    _buildDropdown(
                      hint: _t('Select category', 'வகை தேர்ந்தெடுக்கவும்'),
                      value: _selectedCaste,
                      items: AppDropdownData.casteCategories,
                      normalizer: AppDropdownData.normalizeCaste,
                      icon: Icons.group_outlined,
                      onChanged: (v) => setState(() => _selectedCaste = v),
                    ),

                    const SizedBox(height: 32),

                    // Save Button
                    ElevatedButton(
                      onPressed: profileProvider.isLoading ? null : _saveProfile,
                      child: profileProvider.isLoading
                          ? const SizedBox(
                              height: 22,
                              width: 22,
                              child: CircularProgressIndicator(
                                  color: Colors.white, strokeWidth: 2.5),
                            )
                          : Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(Icons.search, size: 22),
                                const SizedBox(width: 8),
                                Text(
                                  _t(
                                    AppStrings.saveProfile,
                                    AppStrings.saveProfileTamil,
                                  ),
                                  style: GoogleFonts.notoSans(
                                      fontSize: 17,
                                      fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                    ),

                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String emoji, String label) {
    return Row(
      children: [
        Text(emoji, style: const TextStyle(fontSize: 20)),
        const SizedBox(width: 8),
        Text(
          label,
          style: GoogleFonts.notoSans(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
      ],
    );
  }

  Widget _buildLabel(String label) {
    return Text(
      label,
      style: GoogleFonts.notoSans(
        fontSize: 15,
        fontWeight: FontWeight.w600,
        color: AppColors.textPrimary,
      ),
    );
  }

  Widget _buildGenderSelector() {
    final genders = [
      {'label': 'Male / ஆண்', 'icon': '👨', 'value': 'Male'},
      {'label': 'Female / பெண்', 'icon': '👩', 'value': 'Female'},
      {'label': 'Other', 'icon': '🧑', 'value': 'Other'},
    ];

    return Row(
      children: genders.map((g) {
        final isSelected = _selectedGender == g['value'];
        return Expanded(
          child: GestureDetector(
            onTap: () => setState(() => _selectedGender = g['value'] as String),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: const EdgeInsets.only(right: 8),
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColors.primary
                    : AppColors.surface,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: isSelected
                      ? AppColors.primary
                      : AppColors.border,
                  width: isSelected ? 2 : 1,
                ),
              ),
              child: Column(
                children: [
                  Text(g['icon']!, style: const TextStyle(fontSize: 22)),
                  const SizedBox(height: 4),
                  Text(
                    g['value']!,
                    style: GoogleFonts.notoSans(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: isSelected
                          ? Colors.white
                          : AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildDropdown({
    required String hint,
    required String? value,
    required List<Map<String, String>> items,
    required IconData icon,
    required ValueChanged<String?> onChanged,
    String? Function(String?)? normalizer,
  }) {
    final sanitizedValue = AppDropdownData.sanitizeValue(
      value,
      items,
      normalizer: normalizer,
    );
    final dropdownItems = AppDropdownData.buildSafeDropdownItems(
      items,
      style: GoogleFonts.notoSans(fontSize: 15),
    );

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      child: DropdownButtonFormField<String>(
        value: sanitizedValue,
        hint: Row(
          children: [
            Icon(icon, color: AppColors.textHint, size: 20),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                hint,
                style: GoogleFonts.notoSans(
                  color: AppColors.textHint,
                  fontSize: 16,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        items: dropdownItems,
        onChanged: onChanged,
        decoration: const InputDecoration(
          border: InputBorder.none,
          contentPadding:
              EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),
        isExpanded: true,
        icon: const Icon(Icons.keyboard_arrow_down,
            color: AppColors.primary),
        dropdownColor: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
    );
  }
}

class _LanguageSwitcher extends StatelessWidget {
  final bool isTamil;
  final ValueChanged<bool> onChanged;
  const _LanguageSwitcher(
      {required this.isTamil, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onChanged(!isTamil),
      child: Container(
        padding:
            const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.2),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.white.withOpacity(0.4)),
        ),
        child: Text(
          isTamil ? 'EN' : 'தமிழ்',
          style: GoogleFonts.notoSans(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 13),
        ),
      ),
    );
  }
}
