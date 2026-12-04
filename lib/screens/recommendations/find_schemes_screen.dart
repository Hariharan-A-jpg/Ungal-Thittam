import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_colors.dart';
import '../../core/constants/app_dropdown_data.dart';
import '../../models/citizen_profile_model.dart';
import '../../providers/profile_provider.dart';
import '../../providers/scheme_provider.dart';
import '../../services/eligibility_engine.dart';
import '../../services/ai_recommendation_service.dart';
import '../../widgets/voice_assistant_modal.dart';
import 'recommendation_results_screen.dart';

class FindSchemesScreen extends StatefulWidget {
  const FindSchemesScreen({super.key});

  @override
  State<FindSchemesScreen> createState() => _FindSchemesScreenState();
}

class _FindSchemesScreenState extends State<FindSchemesScreen> {
  final _formKey = GlobalKey<FormState>();
  final AIRecommendationService _aiService = AIRecommendationService();

  int _currentStep = 0;
  bool _isTamil = false;
  bool _isAiChatMode = false;
  bool _isProcessing = false;

  // Controllers
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _ageController = TextEditingController();
  final TextEditingController _incomeController = TextEditingController();
  final TextEditingController _talukController = TextEditingController();
  final TextEditingController _currentCourseController = TextEditingController();
  final TextEditingController _landAcresController = TextEditingController();
  final TextEditingController _businessTypeController = TextEditingController();
  final TextEditingController _aiInputController = TextEditingController();

  // Profile Form States
  String? _selectedGender = 'Male';
  String? _selectedMaritalStatus = 'Single';
  String? _selectedCaste = 'BC';
  String? _selectedDistrict = 'Chennai';
  String _areaType = 'Rural';
  int _familySize = 3;
  int _numberOfChildren = 0;
  String _rationCardType = 'PHH';

  String? _educationLevel = 'ug';
  bool _isStudent = false;
  String _institutionType = 'Government';
  bool _isHosteller = false;

  String? _employmentStatus = 'Employed';
  String? _occupation = 'student';
  String? _employmentSector = 'private';

  bool _isFarmer = false;
  String _farmerCategory = 'small';

  bool _isEntrepreneur = false;
  bool _hasMsmeRegistration = false;
  bool _needsBusinessLoan = false;

  bool _isDifferentlyAbled = false;
  int _disabilityPercentage = 40;
  bool _isDestituteWidow = false;

  // AI Intake Feedback
  AIExtractedProfile? _lastAiExtracted;

  final List<String> _casteCategories = const [
    'BC', 'MBC', 'SC', 'ST', 'OBC', 'Minority', 'General'
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _prefillFromProfile());
  }

  void _prefillFromProfile() {
    final profile = context.read<ProfileProvider>().profile;
    if (profile != null) {
      if (profile.name.isNotEmpty) _nameController.text = profile.name;
      if (profile.age > 0) _ageController.text = profile.age.toString();
      if (profile.annualIncome > 0) _incomeController.text = profile.annualIncome.toString();
      if (profile.gender.isNotEmpty) {
        _selectedGender = AppDropdownData.normalizeGender(profile.gender);
      }
      if (profile.district.isNotEmpty) {
        _selectedDistrict = AppDropdownData.normalizeDistrict(profile.district);
      }
      if (profile.casteCategory.isNotEmpty) {
        _selectedCaste = AppDropdownData.normalizeCaste(profile.casteCategory);
      }
      if (profile.occupation.isNotEmpty) {
        _occupation = AppDropdownData.normalizeOccupation(profile.occupation);
        if (profile.isStudent || _occupation == 'student') _isStudent = true;
        if (profile.isFarmer || _occupation == 'farmer' || _occupation == 'agri_labourer') _isFarmer = true;
      }
      setState(() {});
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _ageController.dispose();
    _incomeController.dispose();
    _talukController.dispose();
    _currentCourseController.dispose();
    _landAcresController.dispose();
    _businessTypeController.dispose();
    _aiInputController.dispose();
    super.dispose();
  }

  String _t(String en, String ta) => _isTamil ? ta : en;

  CitizenProfileModel _buildCurrentProfile() {
    final effectiveOcc = _occupation ?? 'student';
    return CitizenProfileModel(
      name: _nameController.text.trim(),
      age: int.tryParse(_ageController.text.trim()) ?? 0,
      gender: _selectedGender ?? 'Male',
      maritalStatus: _selectedMaritalStatus ?? 'Single',
      isDifferentlyAbled: _isDifferentlyAbled,
      disabilityPercentage: _isDifferentlyAbled ? _disabilityPercentage : 0,
      casteCategory: _selectedCaste ?? 'General',
      state: 'Tamil Nadu',
      district: _selectedDistrict ?? 'Chennai',
      taluk: _talukController.text.trim(),
      areaType: _areaType,
      familySize: _familySize,
      numberOfChildren: _numberOfChildren,
      annualFamilyIncome: int.tryParse(_incomeController.text.trim()) ?? 0,
      rationCardType: _rationCardType,
      educationLevel: _educationLevel ?? 'ug',
      currentCourse: _currentCourseController.text.trim(),
      isStudent: _isStudent || effectiveOcc == 'student',
      institutionType: _institutionType,
      isHosteller: _isHosteller,
      employmentStatus: _employmentStatus ?? 'Employed',
      occupation: effectiveOcc,
      employmentSector: _employmentSector ?? 'private',
      isFarmer: _isFarmer || (effectiveOcc == 'farmer' || effectiveOcc == 'agri_labourer'),
      landHoldingAcres: double.tryParse(_landAcresController.text.trim()) ?? 0.0,
      farmerCategory: _farmerCategory,
      isEntrepreneur: _isEntrepreneur || effectiveOcc == 'entrepreneur',
      businessType: _businessTypeController.text.trim(),
      hasMsmeRegistration: _hasMsmeRegistration,
      needsBusinessLoan: _needsBusinessLoan,
      isDestituteWidow: _isDestituteWidow,
    );
  }

  void _applyAiExtractedProfile(CitizenProfileModel p) {
    setState(() {
      if (p.name.isNotEmpty) _nameController.text = p.name;
      if (p.age > 0) _ageController.text = p.age.toString();
      if (p.gender.isNotEmpty) {
        _selectedGender = AppDropdownData.normalizeGender(p.gender);
      }
      if (p.district.isNotEmpty) {
        _selectedDistrict = AppDropdownData.normalizeDistrict(p.district);
      }
      if (p.annualFamilyIncome > 0) {
        _incomeController.text = p.annualFamilyIncome.toString();
      }
      if (p.casteCategory.isNotEmpty) {
        _selectedCaste = AppDropdownData.normalizeCaste(p.casteCategory);
      }
      if (p.occupation.isNotEmpty) {
        _occupation = AppDropdownData.normalizeOccupation(p.occupation);
      }
      if (p.isStudent) {
        _isStudent = true;
        _occupation = 'student';
      }
      if (p.isFarmer) {
        _isFarmer = true;
        _occupation = 'farmer';
      }
      if (p.isEntrepreneur) {
        _isEntrepreneur = true;
        _occupation = 'entrepreneur';
      }
      if (p.employmentStatus.isNotEmpty) {
        _employmentStatus = p.employmentStatus;
      }
      if (p.isDifferentlyAbled) {
        _isDifferentlyAbled = true;
      }
    });
  }

  void _processAiIntake() {
    final query = _aiInputController.text.trim();
    if (query.isEmpty) return;

    final current = _buildCurrentProfile();
    final extracted = _aiService.parseConversationalProfile(
      naturalQuery: query,
      existingProfile: current,
    );

    setState(() {
      _lastAiExtracted = extracted;
    });

    _applyAiExtractedProfile(extracted.updatedProfile);
  }

  Future<void> _submitAndFindSchemes() async {
    final age = int.tryParse(_ageController.text.trim()) ?? 0;
    if (age <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(_t('Please enter a valid age', 'சரியான வயதை உள்ளிடவும்')),
          backgroundColor: AppColors.error,
        ),
      );
      setState(() => _currentStep = 0);
      return;
    }

    if (_selectedGender == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(_t('Please select your gender', 'பாலினத்தை தேர்ந்தெடுக்கவும்')),
          backgroundColor: AppColors.error,
        ),
      );
      setState(() => _currentStep = 0);
      return;
    }

    setState(() => _isProcessing = true);

    final citizenProfile = _buildCurrentProfile();
    final schemeProvider = context.read<SchemeProvider>();
    final allSchemes = schemeProvider.allSchemes;

    // 1. Structured Rule-based Eligibility Filtering
    final eligibilityResult = EligibilityEngine.evaluateAll(
      profile: citizenProfile,
      schemes: allSchemes,
    );

    // 2. Grounded AI Personalization & Explanation
    final allEvaluations = [
      ...eligibilityResult.eligibleSchemes,
      ...eligibilityResult.potentiallyEligibleSchemes,
    ];
    final aiRecommendations = _aiService.generateGroundedRecommendations(
      profile: citizenProfile,
      evaluations: allEvaluations,
    );

    // Small delay to provide clean AI thinking feedback
    await Future.delayed(const Duration(milliseconds: 600));

    if (mounted) {
      setState(() => _isProcessing = false);

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => RecommendationResultsScreen(
            citizenProfile: citizenProfile,
            eligibilityResult: eligibilityResult,
            aiRecommendations: aiRecommendations,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          _t('Find Schemes For Me', 'எனக்கான திட்டங்கள்'),
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          // Language Toggle
          IconButton(
            icon: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.25),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.white.withOpacity(0.4)),
              ),
              child: Text(
                _isTamil ? 'EN' : 'த',
                style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13),
              ),
            ),
            onPressed: () => setState(() => _isTamil = !_isTamil),
          ),
          // Toggle AI Quick-Fill Mode
          IconButton(
            icon: Icon(_isAiChatMode ? Icons.view_list_rounded : Icons.auto_awesome_rounded),
            tooltip: _isAiChatMode ? 'Multi-Step Form' : 'AI Quick-Fill',
            onPressed: () => setState(() => _isAiChatMode = !_isAiChatMode),
          ),
        ],
      ),
      body: _isProcessing
          ? _buildLoadingState()
          : _isAiChatMode
              ? _buildAiIntakeMode()
              : _buildMultiStepForm(),
    );
  }

  Widget _buildLoadingState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: const CircularProgressIndicator(
              color: AppColors.primary,
              strokeWidth: 3.5,
            ),
          ),
          const SizedBox(height: 24),
          Text(
            _t('AI Analyzing Your Profile...', 'AI உங்கள் சுயவிவரத்தை பகுப்பாய்வு செய்கிறது...'),
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: Text(
              _t(
                'Checking strict rules across 50+ Tamil Nadu and Central schemes to find your exact matches.',
                'உங்களுக்கான திட்டங்களை கண்டறிய தமிழ்நாடு மற்றும் மத்திய அரசு விதிகளை சரிபார்க்கிறது.',
              ),
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(fontSize: 13, color: AppColors.textSecondary),
            ),
          ),
        ],
      ),
    );
  }

  // ──────────────────────────────────────────────────────────────────────────
  // MODE A: MULTI-STEP FORM
  // ──────────────────────────────────────────────────────────────────────────
  Widget _buildMultiStepForm() {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          // Header Banner
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
            decoration: const BoxDecoration(
              gradient: AppColors.primaryGradient,
            ),
            child: Row(
              children: [
                const Text('📋', style: TextStyle(fontSize: 24)),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _t('Step ${_currentStep + 1} of 5', 'படி ${_currentStep + 1} / 5'),
                        style: GoogleFonts.poppins(
                          color: Colors.white70,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        _getStepTitle(_currentStep),
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                TextButton.icon(
                  style: TextButton.styleFrom(
                    backgroundColor: Colors.white.withOpacity(0.2),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  ),
                  icon: const Icon(Icons.auto_awesome, size: 16),
                  label: Text(_t('AI Fill', 'AI நிரப்பு'), style: const TextStyle(fontSize: 12)),
                  onPressed: () => setState(() => _isAiChatMode = true),
                ),
              ],
            ),
          ),

          // Stepper Progress Indicators
          LinearProgressIndicator(
            value: (_currentStep + 1) / 5,
            backgroundColor: Colors.grey.shade200,
            valueColor: const AlwaysStoppedAnimation<Color>(AppColors.secondary),
            minHeight: 4,
          ),

          // Step Body
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: _buildCurrentStepContent(),
            ),
          ),

          // Bottom Step Navigation Bar
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.06),
                  blurRadius: 10,
                  offset: const Offset(0, -4),
                ),
              ],
            ),
            child: Row(
              children: [
                if (_currentStep > 0)
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => setState(() => _currentStep--),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      child: Text(_t('Back', 'பின்செல்')),
                    ),
                  ),
                if (_currentStep > 0) const SizedBox(width: 12),
                Expanded(
                  flex: 2,
                  child: ElevatedButton(
                    onPressed: () {
                      if (_currentStep < 4) {
                        setState(() => _currentStep++);
                      } else {
                        _submitAndFindSchemes();
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          _currentStep < 4
                              ? _t('Continue', 'தொடரவும்')
                              : _t('Analyze & Find Schemes ✨', 'திட்டங்களை கண்டறியவும் ✨'),
                          style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                        if (_currentStep < 4) const SizedBox(width: 6),
                        if (_currentStep < 4)
                          const Icon(Icons.arrow_forward, color: Colors.white, size: 18),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _getStepTitle(int step) {
    switch (step) {
      case 0:
        return _t('Personal Details', 'தனிநபர் விவரங்கள்');
      case 1:
        return _t('Location in Tamil Nadu', 'இருப்பிட விவரம் (தமிழ்நாடு)');
      case 2:
        return _t('Education & Employment', 'கல்வி மற்றும் தொழில்');
      case 3:
        return _t('Family & Economic Status', 'குடும்பம் & வருமானம்');
      case 4:
        return _t('Special Criteria & Verification', 'சிறப்புத் தகுதிகள் & நிபந்தனைகள்');
      default:
        return '';
    }
  }

  Widget _buildCurrentStepContent() {
    switch (_currentStep) {
      case 0:
        return _buildPersonalStep();
      case 1:
        return _buildLocationStep();
      case 2:
        return _buildEducationOccupationStep();
      case 3:
        return _buildEconomicStep();
      case 4:
        return _buildConditionalStep();
      default:
        return const SizedBox.shrink();
    }
  }

  // ── Step 1: Personal Details ──
  Widget _buildPersonalStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildTextField(
          controller: _nameController,
          label: _t('Full Name (Citizen)', 'முழுப் பெயர்'),
          hint: 'e.g. Anitha R or Muthu K',
          icon: Icons.person_outline,
        ),
        const SizedBox(height: 16),
        _buildTextField(
          controller: _ageController,
          label: _t('Age (Years)*', 'வயது (ஆண்டுகள்)*'),
          hint: 'e.g. 21',
          keyboardType: TextInputType.number,
          icon: Icons.calendar_today_outlined,
        ),
        const SizedBox(height: 16),
        _buildLabel(_t('Gender*', 'பாலினம்*')),
        Row(
          children: [
            _buildChoiceChip('Female', 'பெண்', _selectedGender == 'Female', () {
              setState(() => _selectedGender = 'Female');
            }),
            const SizedBox(width: 10),
            _buildChoiceChip('Male', 'ஆண்', _selectedGender == 'Male', () {
              setState(() => _selectedGender = 'Male');
            }),
            const SizedBox(width: 10),
            _buildChoiceChip('Other', 'மற்றவை', _selectedGender == 'Other', () {
              setState(() => _selectedGender = 'Other');
            }),
          ],
        ),
        const SizedBox(height: 16),
        _buildLabel(_t('Marital Status', 'திருமண நிலை')),
        Wrap(
          spacing: 8,
          children: ['Single', 'Married', 'Widowed', 'Deserted'].map((m) {
            return ChoiceChip(
              label: Text(m, style: GoogleFonts.poppins(fontSize: 12)),
              selected: _selectedMaritalStatus == m,
              onSelected: (val) {
                if (val) setState(() => _selectedMaritalStatus = m);
              },
            );
          }).toList(),
        ),
        const SizedBox(height: 18),
        _buildLabel(_t('Social Category / Community', 'சமூகப் பிரிவு')),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: _casteCategories.map((c) {
            return ChoiceChip(
              label: Text(c, style: GoogleFonts.poppins(fontSize: 13)),
              selected: _selectedCaste == c,
              selectedColor: AppColors.primary.withOpacity(0.15),
              onSelected: (val) {
                if (val) setState(() => _selectedCaste = c);
              },
            );
          }).toList(),
        ),
        const SizedBox(height: 18),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(
            _t('Differently Abled (PwD)', 'மாற்றுத்திறனாளி'),
            style: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 14),
          ),
          subtitle: Text(
            _t('Have disability of 40% or more', '40% அல்லது அதற்கு மேற்பட்ட மாற்றுத்திறன்'),
            style: GoogleFonts.poppins(fontSize: 12, color: AppColors.textSecondary),
          ),
          value: _isDifferentlyAbled,
          activeColor: AppColors.primary,
          onChanged: (val) => setState(() => _isDifferentlyAbled = val),
        ),
      ],
    );
  }

  // ── Step 2: Location Details ──
  Widget _buildLocationStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.08),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.primary.withOpacity(0.2)),
          ),
          child: Row(
            children: [
              const Icon(Icons.location_on, color: AppColors.primary),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  _t(
                    'Target State: Tamil Nadu (Schemes applicable to TN residents)',
                    'இலக்கு மாநிலம்: தமிழ்நாடு (தமிழ்நாட்டு குடிமக்களுக்கான திட்டங்கள்)',
                  ),
                  style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w500),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        _buildLabel(_t('District in Tamil Nadu*', 'மாவட்டம்*')),
        DropdownButtonFormField<String>(
          value: AppDropdownData.sanitizeValue(
            _selectedDistrict,
            AppDropdownData.districts,
            normalizer: AppDropdownData.normalizeDistrict,
          ),
          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          ),
          items: AppDropdownData.buildSafeDropdownItems(
            AppDropdownData.districts,
            style: GoogleFonts.poppins(fontSize: 14),
          ),
          onChanged: (val) => setState(() => _selectedDistrict = val),
        ),
        const SizedBox(height: 16),
        _buildTextField(
          controller: _talukController,
          label: _t('Taluk / Block (Optional)', 'வட்டம் / தாலுகா (விருப்பத்தேர்வு)'),
          hint: 'e.g. Pollachi or Ambattur',
          icon: Icons.map_outlined,
        ),
        const SizedBox(height: 16),
        _buildLabel(_t('Area Type', 'பகுதி வகை')),
        Row(
          children: [
            _buildChoiceChip('Rural (கிராமப்புறம்)', 'கிராமப்புறம்', _areaType == 'Rural', () {
              setState(() => _areaType = 'Rural');
            }),
            const SizedBox(width: 12),
            _buildChoiceChip('Urban (நகர்ப்புறம்)', 'நகர்ப்புறம்', _areaType == 'Urban', () {
              setState(() => _areaType = 'Urban');
            }),
          ],
        ),
      ],
    );
  }

  // ── Step 3: Education & Occupation ──
  Widget _buildEducationOccupationStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLabel(_t('Current Primary Occupation / Status*', 'தற்போதைய தொழில் / நிலை*')),
        DropdownButtonFormField<String>(
          value: AppDropdownData.sanitizeValue(
            _occupation,
            AppDropdownData.occupations,
            normalizer: AppDropdownData.normalizeOccupation,
          ),
          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          ),
          items: AppDropdownData.buildSafeDropdownItems(
            AppDropdownData.occupations,
            style: GoogleFonts.poppins(fontSize: 14),
          ),
          onChanged: (val) {
            setState(() {
              _occupation = val;
              if (val == 'student') {
                _isStudent = true;
                _employmentStatus = 'Student';
              } else if (val == 'farmer' || val == 'agri_labourer') {
                _isFarmer = true;
                _employmentStatus = 'Self-Employed';
              } else if (val == 'entrepreneur') {
                _isEntrepreneur = true;
                _employmentStatus = 'Self-Employed';
              } else if (val == 'unemployed') {
                _employmentStatus = 'Unemployed';
              }
            });
          },
        ),
        const SizedBox(height: 16),
        CheckboxListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(_t('Currently a Student', 'தற்போது மாணவர்')),
          value: _isStudent,
          activeColor: AppColors.primary,
          onChanged: (val) => setState(() => _isStudent = val ?? false),
        ),
        CheckboxListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(_t('Farmer / Owns Agricultural Land', 'விவசாயி / விவசாய நிலம் உள்ளது')),
          value: _isFarmer,
          activeColor: AppColors.primary,
          onChanged: (val) => setState(() => _isFarmer = val ?? false),
        ),
        CheckboxListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(_t('Entrepreneur / MSME Business Owner', 'தொழில்முனைவோர் / சிறு தொழில்')),
          value: _isEntrepreneur,
          activeColor: AppColors.primary,
          onChanged: (val) => setState(() => _isEntrepreneur = val ?? false),
        ),
        const SizedBox(height: 12),
        _buildLabel(_t('Highest Education Level', 'கல்வித் தகுதி')),
        DropdownButtonFormField<String>(
          value: AppDropdownData.sanitizeValue(
            _educationLevel,
            AppDropdownData.educationLevels,
            normalizer: AppDropdownData.normalizeEducation,
          ),
          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          ),
          items: AppDropdownData.buildSafeDropdownItems(
            AppDropdownData.educationLevels,
            style: GoogleFonts.poppins(fontSize: 14),
          ),
          onChanged: (val) => setState(() => _educationLevel = val),
        ),
        const SizedBox(height: 14),
        _buildLabel(_t('Employment Sector', 'பணித்துறை')),
        DropdownButtonFormField<String>(
          value: AppDropdownData.sanitizeValue(
            _employmentSector,
            AppDropdownData.employmentSectors,
            normalizer: AppDropdownData.normalizeEmploymentSector,
          ),
          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          ),
          items: AppDropdownData.buildSafeDropdownItems(
            AppDropdownData.employmentSectors,
            style: GoogleFonts.poppins(fontSize: 14),
          ),
          onChanged: (val) => setState(() => _employmentSector = val),
        ),
      ],
    );
  }

  // ── Step 4: Economic & Family Details ──
  Widget _buildEconomicStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildTextField(
          controller: _incomeController,
          label: _t('Annual Family Income (₹)*', 'குடும்ப ஆண்டு வருமானம் (₹)*'),
          hint: 'e.g. 150000 (1.5 Lakhs)',
          keyboardType: TextInputType.number,
          icon: Icons.currency_rupee,
        ),
        const SizedBox(height: 16),
        _buildLabel(_t('Ration Card / Food Security Category', 'ரேஷன் அட்டை வகை')),
        DropdownButtonFormField<String>(
          value: AppDropdownData.sanitizeValue(
            _rationCardType,
            AppDropdownData.rationCardTypes,
            normalizer: AppDropdownData.normalizeRationCard,
          ),
          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          ),
          items: AppDropdownData.buildSafeDropdownItems(
            AppDropdownData.rationCardTypes,
            style: GoogleFonts.poppins(fontSize: 13),
          ),
          onChanged: (val) => setState(() => _rationCardType = val ?? 'PHH'),
        ),
        const SizedBox(height: 16),
        _buildLabel(_t('Family Size (Total Members)', 'குடும்ப உறுப்பினர்கள் எண்ணிக்கை')),
        Row(
          children: [
            IconButton(
              icon: const Icon(Icons.remove_circle_outline),
              onPressed: () {
                if (_familySize > 1) setState(() => _familySize--);
              },
            ),
            Text('$_familySize', style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold)),
            IconButton(
              icon: const Icon(Icons.add_circle_outline),
              onPressed: () => setState(() => _familySize++),
            ),
          ],
        ),
        const SizedBox(height: 14),
        _buildLabel(_t('Number of Children', 'குழந்தைகள் எண்ணிக்கை')),
        Row(
          children: [
            IconButton(
              icon: const Icon(Icons.remove_circle_outline),
              onPressed: () {
                if (_numberOfChildren > 0) setState(() => _numberOfChildren--);
              },
            ),
            Text('$_numberOfChildren', style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold)),
            IconButton(
              icon: const Icon(Icons.add_circle_outline),
              onPressed: () => setState(() => _numberOfChildren++),
            ),
          ],
        ),
      ],
    );
  }


  // ── Step 5: Conditional Branching Questions ──
  Widget _buildConditionalStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.amber.shade50,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.amber.shade300),
          ),
          child: Row(
            children: [
              const Icon(Icons.help_outline, color: Colors.amber),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  _t(
                    'Smart Conditional Questions: Asked only because of your profile selections.',
                    'ஸ்மார்ட் நிபந்தனைக் கேள்விகள்: உங்கள் தேர்வுகளின் அடிப்படையில் மட்டுமே கேட்கப்படுகின்றன.',
                  ),
                  style: GoogleFonts.poppins(fontSize: 12, color: Colors.black87),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),

        // Conditional 1: Student Branch
        if (_isStudent) ...[
          _buildConditionalSection(
            title: '🎓 Student Details',
            children: [
              _buildTextField(
                controller: _currentCourseController,
                label: _t('Current Course / Stream', 'படிக்கும் படிப்பு / துறை'),
                hint: 'e.g. B.E Computer Science or B.Com',
              ),
              const SizedBox(height: 12),
              _buildLabel(_t('Institution Type', 'கல்லூரி / பள்ளி வகை')),
              Row(
                children: [
                  _buildChoiceChip('Government', 'அரசு', _institutionType == 'Government', () {
                    setState(() => _institutionType = 'Government');
                  }),
                  const SizedBox(width: 8),
                  _buildChoiceChip('Govt-Aided', 'அரசு உதவி', _institutionType == 'Government-Aided', () {
                    setState(() => _institutionType = 'Government-Aided');
                  }),
                  const SizedBox(width: 8),
                  _buildChoiceChip('Private', 'தனியார்', _institutionType == 'Private', () {
                    setState(() => _institutionType = 'Private');
                  }),
                ],
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(_t('Hosteller (Government/College Hostel)', 'விடுதி மாணவர்')),
                value: _isHosteller,
                activeColor: AppColors.primary,
                onChanged: (val) => setState(() => _isHosteller = val),
              ),
            ],
          ),
          const SizedBox(height: 16),
        ],

        // Conditional 2: Farmer Branch
        if (_isFarmer) ...[
          _buildConditionalSection(
            title: '🚜 Agriculture & Farmer Details',
            children: [
              _buildTextField(
                controller: _landAcresController,
                label: _t('Land Holding in Acres', 'விவசாய நிலத்தின் அளவு (ஏக்கர்)'),
                hint: 'e.g. 2.5',
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
              ),
              const SizedBox(height: 12),
              _buildLabel(_t('Farmer Category', 'விவசாயி வகை')),
              DropdownButtonFormField<String>(
                value: AppDropdownData.sanitizeValue(
                  _farmerCategory,
                  AppDropdownData.farmerCategories,
                  normalizer: AppDropdownData.normalizeFarmerCategory,
                ),
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                ),
                items: AppDropdownData.buildSafeDropdownItems(
                  AppDropdownData.farmerCategories,
                ),
                onChanged: (val) => setState(() => _farmerCategory = val ?? 'small'),
              ),
            ],
          ),
          const SizedBox(height: 16),
        ],

        // Conditional 3: Entrepreneur Branch
        if (_isEntrepreneur) ...[
          _buildConditionalSection(
            title: '🚀 Business & Entrepreneur Details',
            children: [
              _buildTextField(
                controller: _businessTypeController,
                label: _t('Type of Venture / Business', 'தொழில் வகை'),
                hint: 'e.g. Food Processing, Retail, Fabrication',
              ),
              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(_t('Has Udyam / MSME Registration', 'MSME பதிவு உள்ளது')),
                value: _hasMsmeRegistration,
                activeColor: AppColors.primary,
                onChanged: (val) => setState(() => _hasMsmeRegistration = val ?? false),
              ),
              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(_t('Seeking Government Subsidy Loan', 'அரசு மானியக் கடன் தேவை')),
                value: _needsBusinessLoan,
                activeColor: AppColors.primary,
                onChanged: (val) => setState(() => _needsBusinessLoan = val ?? false),
              ),
            ],
          ),
          const SizedBox(height: 16),
        ],

        // Conditional 4: Differently Abled Branch
        if (_isDifferentlyAbled) ...[
          _buildConditionalSection(
            title: '♿ Differently Abled Details',
            children: [
              _buildLabel(_t('Disability Percentage: $_disabilityPercentage%', 'ஊனத்தின் அளவு: $_disabilityPercentage%')),
              Slider(
                value: _disabilityPercentage.toDouble(),
                min: 40,
                max: 100,
                divisions: 12,
                label: '$_disabilityPercentage%',
                activeColor: AppColors.primary,
                onChanged: (val) => setState(() => _disabilityPercentage = val.round()),
              ),
            ],
          ),
          const SizedBox(height: 16),
        ],

        // Conditional 5: Women & Destitute
        if (_selectedGender == 'Female') ...[
          _buildConditionalSection(
            title: '👩 Special Women Status',
            children: [
              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(_t('Destitute Widow / Deserted Wife', 'ஆதரவற்ற விதவை / கணவரால் கைவிடப்பட்டவர்')),
                value: _isDestituteWidow,
                activeColor: AppColors.primary,
                onChanged: (val) => setState(() => _isDestituteWidow = val ?? false),
              ),
            ],
          ),
        ],
      ],
    );
  }

  // ──────────────────────────────────────────────────────────────────────────
  // MODE B: AI CONVERSATIONAL QUICK-FILL INTAKE
  // ──────────────────────────────────────────────────────────────────────────
  Widget _buildAiIntakeMode() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF1E3A8A), Color(0xFF2563EB)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                const Text('🤖', style: TextStyle(fontSize: 32)),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _t('AI Conversational Profile Intake', 'AI உரையாடல் சுயவிவர சேகரிப்பு'),
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _t(
                          'Speak or type your details naturally. The AI will extract your profile and auto-populate the form.',
                          'உங்கள் விவரங்களை இயல்பாக பேசவும் அல்லது தட்டச்சு செய்யவும்.',
                        ),
                        style: GoogleFonts.poppins(color: Colors.white70, fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Speech & Natural Language Input Card
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10, offset: const Offset(0, 4)),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _t('Describe your situation:', 'உங்கள் சூழ்நிலையை விவரிக்கவும்:'),
                  style: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 14),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: _aiInputController,
                  maxLines: 4,
                  style: GoogleFonts.poppins(fontSize: 14),
                  decoration: InputDecoration(
                    hintText: _t(
                      'e.g. "I am a 21-year-old college student from Coimbatore and my family annual income is ₹1.5 lakh."',
                      'எ.கா: "எனக்கு 21 வயது, கோயம்புத்தூரில் கல்லூரி மாணவன், குடும்ப வருமானம் ₹1.5 லட்சம்."',
                    ),
                    filled: true,
                    fillColor: Colors.grey.shade50,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Colors.grey.shade300),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    // Voice Mic Button
                    IconButton(
                      style: IconButton.styleFrom(
                        backgroundColor: AppColors.primary.withOpacity(0.1),
                        foregroundColor: AppColors.primary,
                      ),
                      icon: const Icon(Icons.mic),
                      onPressed: () => VoiceAssistantModal.show(context),
                      tooltip: _t('Speak in Tamil / English', 'குரல் மூலம் பேசுங்கள்'),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: _processAiIntake,
                        icon: const Icon(Icons.auto_awesome, size: 18),
                        label: Text(
                          _t('Extract Profile with AI', 'AI மூலம் பிரித்தெடு'),
                          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // AI Understanding Card
          if (_lastAiExtracted != null) ...[
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.primary.withOpacity(0.3)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.check_circle, color: Colors.green, size: 20),
                      const SizedBox(width: 8),
                      Text(
                        _t('AI Profile Understanding', 'AI சுயவிவர புரிதல்'),
                        style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 15),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _isTamil
                        ? _lastAiExtracted!.aiResponseFeedbackTa
                        : _lastAiExtracted!.aiResponseFeedbackEn,
                    style: GoogleFonts.poppins(fontSize: 13, color: AppColors.textPrimary),
                  ),
                  const Divider(height: 20),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: _lastAiExtracted!.detectedFields.map((f) {
                      return Chip(
                        label: Text(f, style: const TextStyle(fontSize: 12, color: Colors.white)),
                        backgroundColor: AppColors.primary,
                        avatar: const Icon(Icons.done, color: Colors.white, size: 14),
                      );
                    }).toList(),
                  ),
                  if (_lastAiExtracted!.missingFields.isNotEmpty) ...[
                    const SizedBox(height: 12),
                    Text(
                      _t('Missing to verify full eligibility:', 'முழு தகுதியை அறிய தேவைப்படுபவை:'),
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Colors.amber.shade800,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Wrap(
                      spacing: 6,
                      children: _lastAiExtracted!.missingFields.map((m) {
                        return Chip(
                          label: Text(m, style: TextStyle(fontSize: 11, color: Colors.amber.shade900)),
                          backgroundColor: Colors.amber.shade50,
                        );
                      }).toList(),
                    ),
                  ],
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        setState(() => _isAiChatMode = false);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.secondary,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      child: Text(
                        _t('View Form & Review Details →', 'படிவத்தை சரிபார்க்கவும் →'),
                        style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  // ── UI Helper Widgets ──

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        text,
        style: GoogleFonts.poppins(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    String? hint,
    TextInputType keyboardType = TextInputType.text,
    IconData? icon,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLabel(label),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          style: GoogleFonts.poppins(fontSize: 14),
          decoration: InputDecoration(
            hintText: hint,
            prefixIcon: icon != null ? Icon(icon, color: AppColors.primary, size: 20) : null,
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          ),
        ),
      ],
    );
  }

  Widget _buildChoiceChip(String en, String ta, bool isSelected, VoidCallback onSelected) {
    return ChoiceChip(
      label: Text(_t(en, ta), style: GoogleFonts.poppins(fontSize: 13)),
      selected: isSelected,
      selectedColor: AppColors.primary.withOpacity(0.18),
      onSelected: (_) => onSelected(),
    );
  }

  Widget _buildConditionalSection({required String title, required List<Widget> children}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.primary.withOpacity(0.2)),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8, offset: const Offset(0, 3)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: GoogleFonts.poppins(fontSize: 15, fontWeight: FontWeight.bold, color: AppColors.primary),
          ),
          const Divider(height: 16),
          ...children,
        ],
      ),
    );
  }
}
