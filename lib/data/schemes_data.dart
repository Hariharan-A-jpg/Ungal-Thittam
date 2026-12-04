import '../models/scheme_model.dart';

class SchemesData {
  static final List<SchemeModel> allSchemes = [
    // ─── EDUCATION SCHEMES ─────────────────────────────────────────────────────

    SchemeModel(
      id: 'edu_001',
      name: 'CM Breakfast Scheme',
      nameTamil: 'முதலமைச்சர் காலை உணவு திட்டம்',
      description:
          'Free nutritious breakfast for government school students from Class 1 to 5 to improve attendance and reduce dropout rates.',
      descriptionTamil:
          'அரசு பள்ளி மாணவர்களுக்கு (1 முதல் 5 வகுப்பு வரை) இலவச சத்தான காலை உணவு வழங்கப்படுகிறது. இது வருகை மற்றும் கல்வியை மேம்படுத்துகிறது.',
      category: SchemeCategory.education,
      eligibility:
          'Students studying in Tamil Nadu Government Schools from Class 1 to 5.',
      eligibilityTamil:
          'தமிழ்நாடு அரசு பள்ளிகளில் 1 முதல் 5 வகுப்பு படிக்கும் மாணவர்கள்.',
      benefits:
          '• Free breakfast every school day\n• Nutritious meal (eggs, rice, etc.)\n• Improves concentration and attendance',
      benefitsTamil:
          '• ஒவ்வொரு பள்ளி நாளும் இலவச காலை உணவு\n• சத்தான உணவு (முட்டை, சாதம் போன்றவை)\n• கவனம் மற்றும் வருகையை மேம்படுத்துகிறது',
      applyLink: 'https://www.tnsocialwelfare.tn.gov.in/en/specilisationsnutritious-meal-programme/chief-ministers-breakfast-scheme',
      isCentral: false,
      tags: ['education', 'school', 'breakfast', 'free food', 'student'],
      forStudent: true,
      minAge: 5,
      maxAge: 12,
    ),

    SchemeModel(
      id: 'edu_002',
      name: 'Illam Thedi Kalvi',
      nameTamil: 'இல்லம் தேடி கல்வி',
      description:
          'Volunteer-based evening education program that brings education to children\'s homes. Helps students who missed learning during COVID.',
      descriptionTamil:
          'தன்னார்வலர்கள் மூலம் குழந்தைகளின் வீட்டிற்கே கல்வி கொண்டு செல்லும் திட்டம். கோவிட்டால் கல்வி தடைபட்ட மாணவர்களுக்கு உதவுகிறது.',
      category: SchemeCategory.education,
      eligibility:
          'School children in Tamil Nadu who need additional learning support.',
      eligibilityTamil:
          'கூடுதல் கல்வி ஆதரவு தேவைப்படும் தமிழ்நாட்டு பள்ளி குழந்தைகள்.',
      benefits:
          '• Free home-based tutoring\n• Volunteers teach at your doorstep\n• Focus on foundational literacy & numeracy',
      benefitsTamil:
          '• இலவச வீட்டு ஆசிரியர் கல்வி\n• தன்னார்வலர்கள் வீட்டிற்கே வந்து கற்பிக்கின்றனர்\n• அடிப்படை கல்வி மற்றும் கணிதம்',
      applyLink: 'https://spc.tn.gov.in/illam-thedi-kalvi-scheme/',
      isCentral: false,
      tags: ['education', 'school', 'home learning', 'volunteer', 'student'],
      forStudent: true,
      minAge: 6,
      maxAge: 14,
    ),

    SchemeModel(
      id: 'edu_003',
      name: 'Pudhumai Penn Scheme',
      nameTamil: 'புதுமை பெண் திட்டம்',
      description:
          'Monthly financial assistance of ₹1000 for girl students from government schools who join government colleges. Encourages higher education for women.',
      descriptionTamil:
          'அரசு பள்ளிகளில் படித்த பெண் மாணவிகள் அரசு கல்லூரியில் சேரும்போது மாதம் ₹1000 நிதி உதவி வழங்கப்படுகிறது.',
      category: SchemeCategory.education,
      eligibility:
          '• Girl students from Tamil Nadu\n• Should have studied in Government school\n• Should join Government college',
      eligibilityTamil:
          '• தமிழ்நாட்டு பெண் மாணவிகள்\n• அரசு பள்ளியில் படித்திருக்க வேண்டும்\n• அரசு கல்லூரியில் சேர வேண்டும்',
      benefits:
          '• ₹1000 per month stipend\n• Encourages college education for girls\n• Directly credited to bank account',
      benefitsTamil:
          '• மாதம் ₹1000 கல்வி உதவித்தொகை\n• பெண்கள் கல்லூரி கல்விக்கு ஊக்கம்\n• நேரடியாக வங்கி கணக்கில் வரவு வைக்கப்படும்',
      applyLink: 'https://www.tnsocialwelfare.tn.gov.in/en/specilisationswoman-welfare/pudhumai-penn',
      isCentral: false,
      tags: ['education', 'women', 'girl', 'college', 'scholarship', 'stipend'],
      targetGender: 'female',
      forStudent: true,
      minAge: 18,
      maxAge: 25,
    ),

    SchemeModel(
      id: 'edu_004',
      name: 'Samagra Shiksha Abhiyan',
      nameTamil: 'சமக்ர சிக்ஷா அபியான்',
      description:
          'Central government scheme to provide quality education from pre-school to Class 12 in government schools across India.',
      descriptionTamil:
          'இந்திய அரசு பள்ளிகளில் LKG முதல் 12ம் வகுப்பு வரை தரமான கல்வி வழங்கும் மத்திய அரசு திட்டம்.',
      category: SchemeCategory.education,
      eligibility:
          'Students enrolled in government/aided schools across India.',
      eligibilityTamil:
          'இந்தியாவில் அரசு/அரசு உதவி பெறும் பள்ளிகளில் சேர்ந்த மாணவர்கள்.',
      benefits:
          '• Free textbooks and uniforms\n• Mid-day meals\n• Computer education labs\n• Library facilities',
      benefitsTamil:
          '• இலவச பாடநூல்கள் மற்றும் சீருடைகள்\n• நண்பகல் உணவு\n• கணினி கல்வி ஆய்வகங்கள்\n• நூலக வசதிகள்',
      applyLink: 'https://samagrashiksha.tnschools.gov.in/#/samagra-shiksha',
      isCentral: true,
      tags: ['education', 'school', 'free books', 'uniform', 'central'],
      forStudent: true,
      minAge: 5,
      maxAge: 18,
    ),

    // ─── FARMER SCHEMES ────────────────────────────────────────────────────────

    SchemeModel(
      id: 'farm_001',
      name: 'PM-KISAN Scheme',
      nameTamil: 'பிரதமர் கிசான் திட்டம்',
      description:
          'Central government provides ₹6000 per year directly to farmers\' bank accounts in 3 installments of ₹2000 each.',
      descriptionTamil:
          'மத்திய அரசு விவசாயிகளின் வங்கி கணக்களில் ஆண்டுக்கு ₹6000 நேரடியாக வழங்குகிறது. 3 தவணைகளாக ₹2000 வீதம் வழங்கப்படும்.',
      category: SchemeCategory.farmer,
      eligibility:
          '• Small and marginal farmers\n• Should own agricultural land\n• Family income should be below ₹2 lakh per year',
      eligibilityTamil:
          '• சிறு மற்றும் குறு விவசாயிகள்\n• விவசாய நிலம் வைத்திருக்க வேண்டும்\n• குடும்ப வருமானம் ₹2 லட்சத்திற்கு குறைவாக இருக்க வேண்டும்',
      benefits:
          '• ₹6000 per year (₹2000 × 3 installments)\n• Direct bank transfer\n• No middlemen involved',
      benefitsTamil:
          '• ஆண்டுக்கு ₹6000 (₹2000 × 3 தவணைகள்)\n• நேரடி வங்கி பரிமாற்றம்\n• இடைத்தரகர்கள் இல்லை',
      applyLink: 'https://pmkisan.gov.in',
      isCentral: true,
      tags: ['farmer', 'agriculture', 'income', 'pm-kisan', 'central'],
      forFarmer: true,
      maxIncome: 200000,
    ),

    SchemeModel(
      id: 'farm_002',
      name: 'PM Fasal Bima Yojana',
      nameTamil: 'பிரதமர் பயிர் காப்பீட்டு திட்டம்',
      description:
          'Crop insurance scheme that protects farmers from losses due to natural calamities, pests, and diseases at very low premium rates.',
      descriptionTamil:
          'இயற்கை பேரிடர், பூச்சிகள் மற்றும் நோய்களால் பயிர் இழப்பு ஏற்படும்போது மிக குறைந்த பிரீமியத்தில் காப்பீடு வழங்குகிறது.',
      category: SchemeCategory.farmer,
      eligibility:
          '• Farmers growing notified crops\n• Premium: 2% for Kharif, 1.5% for Rabi crops',
      eligibilityTamil:
          '• அறிவிக்கப்பட்ட பயிர்கள் பயிரிடும் விவசாயிகள்\n• பிரீமியம்: கரீஃப் 2%, ரபி 1.5%',
      benefits:
          '• Crop loss compensation\n• Very low premium rates\n• Covers natural disasters, drought, flood\n• Post-harvest losses covered',
      benefitsTamil:
          '• பயிர் இழப்பு இழப்பீடு\n• மிக குறைந்த பிரீமியம் விகிதங்கள்\n• இயற்கை பேரிடர், வறட்சி, வெள்ளம் உள்ளடக்கியது\n• அறுவடைக்கு பிந்தைய இழப்புகள் உள்ளடங்கும்',
      applyLink: 'https://pmfby.gov.in',
      isCentral: true,
      tags: ['farmer', 'insurance', 'crop', 'agriculture', 'central'],
      forFarmer: true,
    ),

    SchemeModel(
      id: 'farm_003',
      name: 'Uzhavar Sandhai',
      nameTamil: 'உழவர் சந்தை',
      description:
          'Direct farmer market outlets where farmers can sell their produce directly to consumers without any middlemen, getting better prices.',
      descriptionTamil:
          'விவசாயிகள் தங்கள் விளைபொருட்களை நேரடியாக நுகர்வோர்களுக்கு விற்கும் சந்தை. இடைத்தரகர்கள் இல்லாமல் சிறந்த விலை கிடைக்கும்.',
      category: SchemeCategory.farmer,
      eligibility:
          '• Tamil Nadu farmers with valid ID\n• Should register with the Agricultural Department',
      eligibilityTamil:
          '• செல்லுபடியாகும் அடையாளம் உள்ள தமிழ்நாடு விவசாயிகள்\n• விவசாய துறையில் பதிவு செய்திருக்க வேண்டும்',
      benefits:
          '• Better price for produce\n• No middlemen commission\n• Government-managed market\n• Available in 218 locations',
      benefitsTamil:
          '• விளைபொருட்களுக்கு சிறந்த விலை\n• இடைத்தரகர் கமிஷன் இல்லை\n• அரசு நிர்வகிக்கும் சந்தை\n• 218 இடங்களில் கிடைக்கிறது',
      applyLink: 'https://www.agrimark.tn.gov.in/index.php/Infra/us_details',
      isCentral: false,
      tags: ['farmer', 'market', 'direct sale', 'agriculture', 'tn'],
      forFarmer: true,
    ),

    SchemeModel(
      id: 'farm_004',
      name: 'Free Power for Farmers',
      nameTamil: 'விவசாயிகளுக்கு இலவச மின்சாரம்',
      description:
          'Tamil Nadu government provides free electricity to farmers for agricultural purposes up to certain units per month.',
      descriptionTamil:
          'தமிழ்நாடு அரசு விவசாயிகளுக்கு விவசாய தேவைகளுக்கு மாதம் குறிப்பிட்ட அலகுகள் வரை இலவச மின்சாரம் வழங்குகிறது.',
      category: SchemeCategory.farmer,
      eligibility:
          '• Tamil Nadu farmers with agricultural pump sets\n• Should have valid electricity connection',
      eligibilityTamil:
          '• விவசாய பம்ப் செட் உள்ள தமிழ்நாடு விவசாயிகள்\n• செல்லுபடியாகும் மின் இணைப்பு இருக்க வேண்டும்',
      benefits:
          '• Free electricity for agriculture\n• Saves ₹5000-15000 per year\n• No electricity bill for pump sets',
      benefitsTamil:
          '• விவசாயத்திற்கு இலவச மின்சாரம்\n• ஆண்டுக்கு ₹5000-15000 சேமிப்பு\n• பம்ப் செட்டுகளுக்கு மின்சார கட்டணம் இல்லை',
      applyLink: 'https://www.tneb.in/',
      isCentral: false,
      tags: ['farmer', 'electricity', 'free power', 'agriculture', 'tn'],
      forFarmer: true,
    ),

    SchemeModel(
      id: 'farm_005',
      name: 'Kisan Credit Card',
      nameTamil: 'கிசான் கிரெடிட் கார்டு',
      description:
          'Provides farmers with easy credit for agricultural needs at subsidized interest rates. Covers crop production, post-harvest expenses and maintenance needs.',
      descriptionTamil:
          'விவசாயிகளுக்கு குறைந்த வட்டியில் விவசாய தேவைகளுக்கு எளிய கடன் வழங்குகிறது. பயிர் உற்பத்தி, அறுவடைக்கு பிந்தைய செலவுகள் உள்ளடங்கும்.',
      category: SchemeCategory.farmer,
      eligibility:
          '• Farmers, fishermen, and animal husbandry workers\n• Age: 18-75 years',
      eligibilityTamil:
          '• விவசாயிகள், மீனவர்கள் மற்றும் கால்நடை பணியாளர்கள்\n• வயது: 18-75 ஆண்டுகள்',
      benefits:
          '• Credit up to ₹3 lakh at 4% interest\n• Flexible repayment terms\n• Insurance coverage included\n• No collateral up to ₹1.6 lakh',
      benefitsTamil:
          '• 4% வட்டியில் ₹3 லட்சம் வரை கடன்\n• நெகிழ்வான திருப்பச் செலுத்தும் விதிமுறைகள்\n• காப்பீட்டு பாதுகாப்பு உள்ளடங்கியது\n• ₹1.6 லட்சம் வரை ஈட்டயம் இல்லை',
      applyLink: 'https://www.nabard.org',
      isCentral: true,
      tags: ['farmer', 'credit', 'loan', 'agriculture', 'kisan'],
      forFarmer: true,
    ),

    SchemeModel(
      id: 'farm_006',
      name: 'Tamil Nadu Farmer Solar Scheme',
      nameTamil: 'தமிழ்நாடு விவசாயி சூரிய சக்தி திட்டம்',
      description:
          'Subsidized solar pump sets for farmers to reduce electricity costs and ensure reliable power supply for irrigation.',
      descriptionTamil:
          'விவசாயிகளுக்கு மின்சார செலவை குறைக்கவும், நம்பகமான நீர்ப்பாசன மின்சாரம் உறுதி செய்யவும் மானியத்தில் சூரிய ஆற்றல் பம்ப் செட்டுகள்.',
      category: SchemeCategory.farmer,
      eligibility:
          '• Tamil Nadu farmers with agricultural land\n• Priority for small and marginal farmers',
      eligibilityTamil:
          '• விவசாய நிலம் உள்ள தமிழ்நாடு விவசாயிகள்\n• சிறு மற்றும் குறு விவசாயிகளுக்கு முன்னுரிமை',
      benefits:
          '• 90% subsidy on solar pump sets\n• Reliable irrigation power\n• Long-term savings on electricity',
      benefitsTamil:
          '• சூரிய பம்ப் செட்டுகளில் 90% மானியம்\n• நம்பகமான நீர்ப்பாசன மின்சாரம்\n• மின்சாரத்தில் நீண்டகால சேமிப்பு',
      applyLink: 'https://www.teda.in',
      isCentral: false,
      tags: ['farmer', 'solar', 'irrigation', 'agriculture', 'tn'],
      forFarmer: true,
    ),

    // ─── WOMEN WELFARE ─────────────────────────────────────────────────────────

    SchemeModel(
      id: 'women_001',
      name: 'Magalir Urimai Thittam',
      nameTamil: 'மகளிர் உரிமை திட்டம்',
      description:
          'Monthly financial assistance of ₹1000 to women heads of families in Tamil Nadu to support their household needs and empower them financially.',
      descriptionTamil:
          'தமிழ்நாட்டில் குடும்ப தலைவிகளுக்கு வீட்டு தேவைகளை ஆதரிக்கவும், நிதி ரீதியாக வலுப்படுத்தவும் மாதம் ₹1000 நிதி உதவி.',
      category: SchemeCategory.women,
      eligibility:
          '• Woman head of the family in Tamil Nadu\n• Should have a valid ration card\n• Age: 18 years and above',
      eligibilityTamil:
          '• தமிழ்நாட்டில் குடும்ப தலைவி\n• செல்லுபடியாகும் ரேஷன் கார்டு இருக்க வேண்டும்\n• வயது: 18 மற்றும் அதற்கு மேல்',
      benefits:
          '• ₹1000 per month\n• Directly credited to bank account\n• No application fee\n• Aadhaar-linked transfer',
      benefitsTamil:
          '• மாதம் ₹1000\n• நேரடியாக வங்கி கணக்கில் வரவு வைக்கப்படும்\n• விண்ணப்ப கட்டணம் இல்லை\n• ஆதார் இணைந்த பரிமாற்றம்',
      applyLink: 'https://www.makkalurimai.tn.gov.in',
      isCentral: false,
      tags: ['women', 'income', 'financial help', 'family head', 'tn'],
      targetGender: 'female',
      minAge: 18,
    ),

    SchemeModel(
      id: 'women_002',
      name: 'Sumangali Thittam',
      nameTamil: 'சுமங்கலி திட்டம்',
      description:
          'Marriage assistance scheme for daughters from low-income families. Provides financial support to help with wedding expenses.',
      descriptionTamil:
          'குறைந்த வருமான குடும்பங்களின் மகள்களுக்கான திருமண உதவி திட்டம். திருமண செலவுகளுக்கு நிதி ஆதரவு வழங்குகிறது.',
      category: SchemeCategory.women,
      eligibility:
          '• Girl getting married in Tamil Nadu\n• Family income below ₹72,000 per year\n• Bride must have completed Class 6',
      eligibilityTamil:
          '• தமிழ்நாட்டில் திருமணம் செய்து கொள்ளும் பெண்\n• குடும்ப வருமானம் ₹72,000 க்கு குறைவாக\n• மணமகள் 6ம் வகுப்பு முடித்திருக்க வேண்டும்',
      benefits:
          '• ₹50,000 marriage assistance\n• 8 grams of gold\n• Equipment and household items\n• Direct bank transfer',
      benefitsTamil:
          '• ₹50,000 திருமண உதவி\n• 8 கிராம் தங்கம்\n• உபகரணங்கள் மற்றும் வீட்டு பொருட்கள்\n• நேரடி வங்கி பரிமாற்றம்',
      applyLink: 'https://www.tnlabour.in',
      isCentral: false,
      tags: ['women', 'marriage', 'financial help', 'tn'],
      targetGender: 'female',
      maxIncome: 72000,
    ),

    SchemeModel(
      id: 'women_003',
      name: 'PM Ujjwala Yojana',
      nameTamil: 'பிரதமர் உஜ்ஜ்வலா யோஜனா',
      description:
          'Free LPG connection to women from BPL (Below Poverty Line) households. Provides clean cooking fuel to improve health and reduce indoor pollution.',
      descriptionTamil:
          'BPL (வறுமை கோட்டிற்கு கீழ்) குடும்பங்களின் பெண்களுக்கு இலவச LPG இணைப்பு. ஆரோக்கியம் மேம்படவும் உள் மாசுபாடு குறையவும் சுத்தமான சமையல் எரிபொருள்.',
      category: SchemeCategory.women,
      eligibility:
          '• Women above 18 years\n• BPL family or PMAY-G beneficiary\n• Should not have existing LPG connection',
      eligibilityTamil:
          '• 18 வயதுக்கு மேல் பெண்கள்\n• BPL குடும்பம் அல்லது PMAY-G பயனர்\n• ஏற்கனவே LPG இணைப்பு இருக்கக்கூடாது',
      benefits:
          '• Free LPG connection\n• Free first refill\n• Free hotplate (stove)\n• EMI option for subsequent refills',
      benefitsTamil:
          '• இலவச LPG இணைப்பு\n• முதல் நிரப்புதல் இலவசம்\n• இலவச அடுப்பு\n• அடுத்தடுத்த நிரப்புதல்களுக்கு EMI வசதி',
      applyLink: 'https://www.pmuy.gov.in',
      isCentral: true,
      tags: ['women', 'lpg', 'gas', 'cooking', 'central'],
      targetGender: 'female',
      minAge: 18,
    ),

    SchemeModel(
      id: 'women_004',
      name: 'Moovalur Ramamirtham Ammaiyar Ninaivu Scheme',
      nameTamil: 'மூவலூர் இராமாமிர்தம் அம்மையார் நினைவு திட்டம்',
      description:
          'Higher education scholarship for first-generation college-going women students from disadvantaged backgrounds in Tamil Nadu.',
      descriptionTamil:
          'தமிழ்நாட்டில் பிற்படுத்தப்பட்ட பின்னணியில் இருந்து முதல் தலைமுறை கல்லூரி செல்லும் பெண் மாணவிகளுக்கான உயர்கல்வி உதவித்தொகை.',
      category: SchemeCategory.women,
      eligibility:
          '• First-generation college student\n• Eligible communities as per Tamil Nadu Govt\n• Annual income below ₹2 lakh',
      eligibilityTamil:
          '• முதல் தலைமுறை கல்லூரி மாணவி\n• தமிழ்நாடு அரசு குறிப்பிட்ட சமூகங்கள்\n• ஆண்டு வருமானம் ₹2 லட்சத்திற்கு கீழ்',
      benefits:
          '• ₹1000 per month stipend\n• College fee reimbursement\n• Books and stationery allowance',
      benefitsTamil:
          '• மாதம் ₹1000 கல்வி உதவித்தொகை\n• கல்லூரி கட்டண திரும்பப் பெறுதல்\n• புத்தகங்கள் மற்றும் எழுதுபொருள் கொடுப்பனவு',
      applyLink: 'https://www.tnscholarship.in',
      isCentral: false,
      tags: ['women', 'scholarship', 'higher education', 'first generation', 'tn'],
      targetGender: 'female',
      forStudent: true,
      maxIncome: 200000,
    ),

    SchemeModel(
      id: 'women_005',
      name: 'Kalaignar Magalir Urimai Thittam',
      nameTamil: 'கலைஞர் மகளிர் உரிமை திட்டம்',
      description:
          'Self-Help Group (SHG) promotion scheme to empower women through micro-finance, training, and entrepreneurship support.',
      descriptionTamil:
          'சுய உதவிக் குழு (SHG) மூலம் நுண்கடன், பயிற்சி மற்றும் தொழில்முனைவு ஆதரவு வழங்கி பெண்களை வலுப்படுத்தும் திட்டம்.',
      category: SchemeCategory.women,
      eligibility:
          '• Women in Tamil Nadu (18+ years)\n• Can form groups of 10-20 women\n• From rural or urban area',
      eligibilityTamil:
          '• தமிழ்நாடு பெண்கள் (18+ வயது)\n• 10-20 பெண்கள் குழுவாக சேரலாம்\n• கிராமப்புற அல்லது நகர்ப்புற பகுதியில் இருந்து',
      benefits:
          '• Low-interest micro loans\n• Free skill training\n• Market linkage support\n• Bank account opening assistance',
      benefitsTamil:
          '• குறைந்த வட்டியில் நுண்கடன்கள்\n• இலவச திறன் பயிற்சி\n• சந்தை இணைப்பு ஆதரவு\n• வங்கி கணக்கு திறக்க உதவி',
      applyLink: 'https://www.tnsrlm.in',
      isCentral: false,
      tags: ['women', 'SHG', 'self-help', 'micro finance', 'tn'],
      targetGender: 'female',
      minAge: 18,
    ),

    // ─── SCHOLARSHIPS ──────────────────────────────────────────────────────────

    SchemeModel(
      id: 'schol_001',
      name: 'Post Matric Scholarship (SC/ST)',
      nameTamil: 'பிந்தைய மெட்ரிக் உதவித்தொகை (SC/ST)',
      description:
          'Central government scholarship for SC/ST students pursuing post-matriculation courses. Covers tuition, hostel, and maintenance allowance.',
      descriptionTamil:
          'மெட்ரிகுலேஷனுக்கு பிறகு படிக்கும் SC/ST மாணவர்களுக்கான மத்திய அரசு உதவித்தொகை. கல்வி கட்டணம், விடுதி மற்றும் பராமரிப்பு கொடுப்பனவு உள்ளடங்கும்.',
      category: SchemeCategory.scholarship,
      eligibility:
          '• SC/ST category students\n• Studying in recognized institutions\n• Annual family income below ₹2.5 lakh',
      eligibilityTamil:
          '• SC/ST வகை மாணவர்கள்\n• அங்கீகரிக்கப்பட்ட நிறுவனங்களில் படிக்க வேண்டும்\n• குடும்ப வருமானம் ₹2.5 லட்சத்திற்கு கீழ்',
      benefits:
          '• Full tuition fee reimbursement\n• Maintenance allowance\n• Hostel charges covered\n• Study materials allowance',
      benefitsTamil:
          '• முழு கல்வி கட்டண திரும்பப் பெறுதல்\n• பராமரிப்பு கொடுப்பனவு\n• விடுதி கட்டணம் செலுத்தப்படும்\n• படிப்பு பொருட்கள் கொடுப்பனவு',
      applyLink: 'https://scholarships.gov.in',
      isCentral: true,
      tags: ['scholarship', 'SC', 'ST', 'post matric', 'student', 'central'],
      forStudent: true,
      targetCastes: ['SC', 'ST'],
      maxIncome: 250000,
    ),

    SchemeModel(
      id: 'schol_002',
      name: 'BC/MBC Post Matric Scholarship',
      nameTamil: 'BC/MBC பிந்தைய மெட்ரிக் உதவித்தொகை',
      description:
          'Tamil Nadu state scholarship for BC, MBC and DNCs students studying in post-matriculation courses.',
      descriptionTamil:
          'மெட்ரிகுலேஷனுக்கு பிறகு படிக்கும் BC, MBC மற்றும் DNCs மாணவர்களுக்கான தமிழ்நாடு மாநில உதவித்தொகை.',
      category: SchemeCategory.scholarship,
      eligibility:
          '• BC, MBC, or Denotified Communities\n• Studying in Class 11 and above\n• Annual family income below ₹2 lakh',
      eligibilityTamil:
          '• BC, MBC அல்லது Denotified சமூகங்கள்\n• 11ம் வகுப்பு மற்றும் அதற்கு மேல் படிப்பவர்கள்\n• குடும்ப வருமானம் ₹2 லட்சத்திற்கு கீழ்',
      benefits:
          '• Tuition fee reimbursement\n• Maintenance allowance\n• Book grant\n• Computer allowance',
      benefitsTamil:
          '• கல்வி கட்டண திரும்பப் பெறுதல்\n• பராமரிப்பு கொடுப்பனவு\n• புத்தக மானியம்\n• கணினி கொடுப்பனவு',
      applyLink: 'https://www.tnscholarship.in',
      isCentral: false,
      tags: ['scholarship', 'BC', 'MBC', 'post matric', 'student', 'tn'],
      forStudent: true,
      targetCastes: ['BC', 'MBC', 'OBC'],
      maxIncome: 200000,
    ),

    SchemeModel(
      id: 'schol_003',
      name: 'National Means-Cum-Merit Scholarship (NMMS)',
      nameTamil: 'தேசிய வழிமுறை-திறன் உதவித்தொகை (NMMS)',
      description:
          'Central government scholarship to retain meritorious students from economically weaker sections at secondary stage.',
      descriptionTamil:
          'மாध்யமிக நிலையில் பொருளாதாரத்தில் பின்தங்கிய வகுப்பில் திறமையான மாணவர்களை தக்கவைக்க மத்திய அரசு உதவித்தொகை.',
      category: SchemeCategory.scholarship,
      eligibility:
          '• Students in Class 8 studying in government schools\n• Annual family income below ₹3.5 lakh\n• Should clear NMMS exam',
      eligibilityTamil:
          '• அரசு பள்ளிகளில் 8ம் வகுப்பு படிக்கும் மாணவர்கள்\n• குடும்ப வருமானம் ₹3.5 லட்சத்திற்கு கீழ்\n• NMMS தேர்வில் தேர்ச்சி பெற வேண்டும்',
      benefits:
          '• ₹12,000 per year (₹1000/month)\n• Renewable for Class 9 to 12\n• Direct bank transfer',
      benefitsTamil:
          '• ஆண்டுக்கு ₹12,000 (மாதம் ₹1000)\n• 9 முதல் 12 வகுப்பு வரை புதுப்பிக்கலாம்\n• நேரடி வங்கி பரிமாற்றம்',
      applyLink: 'https://scholarships.gov.in',
      isCentral: true,
      tags: ['scholarship', 'merit', 'means', 'student', 'central', 'NMMS'],
      forStudent: true,
      minAge: 13,
      maxAge: 16,
      maxIncome: 350000,
    ),

    SchemeModel(
      id: 'schol_004',
      name: 'Tamil Nadu Merit Scholarship',
      nameTamil: 'தமிழ்நாடு மெரிட் உதவித்தொகை',
      description:
          'Scholarship for students who score high marks in board examinations. Encourages academic excellence in Tamil Nadu schools.',
      descriptionTamil:
          'பலகை பரீட்சைகளில் அதிக மதிப்பெண் பெறும் மாணவர்களுக்கான உதவித்தொகை. தமிழ்நாடு பள்ளிகளில் கல்விச் சிறப்பை ஊக்குவிக்கிறது.',
      category: SchemeCategory.scholarship,
      eligibility:
          '• Tamil Nadu students who scored 90%+ in 10th/12th board exam\n• Should join government/aided college',
      eligibilityTamil:
          '• 10th/12th பலகை பரீட்சையில் 90%+ மதிப்பெண் பெற்ற தமிழ்நாடு மாணவர்கள்\n• அரசு/அரசு உதவி பெறும் கல்லூரியில் சேர வேண்டும்',
      benefits:
          '• ₹3000 to ₹10000 one-time award\n• Certificate of merit\n• Priority in government hostels',
      benefitsTamil:
          '• ₹3000 முதல் ₹10000 வரை ஒரு முறை வழங்கல்\n• மெரிட் சான்றிதழ்\n• அரசு விடுதிகளில் முன்னுரிமை',
      applyLink: 'https://www.myscheme.gov.in/schemes/cmma',
      isCentral: false,
      tags: ['scholarship', 'merit', 'board exam', 'student', 'tn'],
      forStudent: true,
      minAge: 16,
      maxAge: 22,
    ),

    SchemeModel(
      id: 'schol_005',
      name: 'Central Sector Scholarship for College Students',
      nameTamil: 'கல்லூரி மாணவர்களுக்கான மத்திய துறை உதவித்தொகை',
      description:
          'Scholarship for college students from economically weaker sections who scored above 80% in Class 12 board exams.',
      descriptionTamil:
          '12ம் வகுப்பு பலகை தேர்வில் 80%க்கு மேல் மதிப்பெண் பெற்ற பொருளாதார பின்தங்கிய வகுப்பு கல்லூரி மாணவர்களுக்கான உதவித்தொகை.',
      category: SchemeCategory.scholarship,
      eligibility:
          '• Scored above 80% in Class 12\n• Annual family income below ₹8 lakh\n• Not availing any other scholarship',
      eligibilityTamil:
          '• 12ம் வகுப்பில் 80%க்கு மேல் மதிப்பெண்\n• குடும்ப வருமானம் ₹8 லட்சத்திற்கு கீழ்\n• வேறு உதவித்தொகை பெறக்கூடாது',
      benefits:
          '• ₹10,000/year for UG & ₹20,000/year for PG\n• Up to 5 years duration\n• Direct bank transfer',
      benefitsTamil:
          '• UG க்கு ₹10,000/ஆண்டு & PG க்கு ₹20,000/ஆண்டு\n• 5 ஆண்டுகள் வரை\n• நேரடி வங்கி பரிமாற்றம்',
      applyLink: 'https://www.myscheme.gov.in/schemes/csss-cus',
      isCentral: true,
      tags: ['scholarship', 'college', 'UG', 'PG', 'merit', 'central'],
      forStudent: true,
      minAge: 17,
      maxAge: 25,
      maxIncome: 800000,
    ),

    // ─── HEALTH SCHEMES ────────────────────────────────────────────────────────

    SchemeModel(
      id: 'health_001',
      name: 'Makkalai Thedi Maruthuvam',
      nameTamil: 'மக்களை தேடி மருத்துவம்',
      description:
          'Mobile health service that brings medical care to people\'s doorsteps in rural areas. Doctor visits homes and provides free treatment.',
      descriptionTamil:
          'கிராமப்புற பகுதிகளில் மக்களின் வீட்டிற்கே மருத்துவ சேவை கொண்டு வரும் மொபைல் சுகாதார சேவை. மருத்துவர் வீட்டிற்கு வந்து இலவச சிகிச்சை அளிக்கிறார்.',
      category: SchemeCategory.health,
      eligibility:
          '• All Tamil Nadu residents, especially elderly and disabled\n• Priority for rural and remote areas',
      eligibilityTamil:
          '• அனைத்து தமிழ்நாடு குடியிருப்பாளர்கள், குறிப்பாக முதியோர் மற்றும் ஊனமுற்றவர்கள்\n• கிராமப்புற மற்றும் தொலைப்புற பகுதிகளுக்கு முன்னுரிமை',
      benefits:
          '• Free doctor consultation at home\n• Free medicines provided\n• Basic diagnostic tests\n• Referral to hospitals if needed',
      benefitsTamil:
          '• வீட்டில் இலவச மருத்துவ ஆலோசனை\n• இலவச மருந்துகள் வழங்கப்படும்\n• அடிப்படை நோயறிதல் பரிசோதனைகள்\n• தேவைப்பட்டால் மருத்துவமனைக்கு பரிந்துரை',
      applyLink: 'https://www.tn.gov.in/scheme/data_view/23956',
      isCentral: false,
      tags: ['health', 'medical', 'rural', 'doctor', 'free treatment', 'tn'],
    ),

    SchemeModel(
      id: 'health_002',
      name: 'Chief Minister\'s Comprehensive Health Insurance (CMCHIS)',
      nameTamil: 'முதலமைச்சர் விரிவான சுகாதார காப்பீட்டு திட்டம்',
      description:
          'Health insurance scheme providing coverage up to ₹5 lakh per year per family for major illnesses and surgeries at empanelled hospitals.',
      descriptionTamil:
          'பட்டியலிடப்பட்ட மருத்துவமனைகளில் முக்கிய நோய்கள் மற்றும் அறுவை சிகிச்சைகளுக்கு குடும்பத்திற்கு ஆண்டுக்கு ₹5 லட்சம் வரை காப்பீடு.',
      category: SchemeCategory.health,
      eligibility:
          '• Tamil Nadu families with annual income below ₹1.2 lakh\n• Should have government ration card',
      eligibilityTamil:
          '• ஆண்டு வருமானம் ₹1.2 லட்சத்திற்கு கீழ் உள்ள தமிழ்நாடு குடும்பங்கள்\n• அரசு ரேஷன் கார்டு இருக்க வேண்டும்',
      benefits:
          '• ₹5 lakh coverage per family per year\n• 1027 procedures covered\n• Cashless treatment at 400+ hospitals\n• No premium from beneficiary',
      benefitsTamil:
          '• குடும்பத்திற்கு ஆண்டுக்கு ₹5 லட்சம் காப்பீடு\n• 1027 நடைமுறைகள் உள்ளடக்கியது\n• 400+ மருத்துவமனைகளில் பணமில்லா சிகிச்சை\n• பயனர்களிடம் பிரீமியம் இல்லை',
      applyLink: 'https://www.cmchistn.com',
      isCentral: false,
      tags: ['health', 'insurance', 'medical', 'surgery', 'CMCHIS', 'tn'],
      maxIncome: 120000,
    ),

    SchemeModel(
      id: 'health_003',
      name: 'Ayushman Bharat PM-JAY',
      nameTamil: 'ஆயுஷ்மான் பாரத் PM-JAY',
      description:
          'World\'s largest health assurance scheme providing health cover of ₹5 lakh per family per year for secondary and tertiary care hospitalization.',
      descriptionTamil:
          'இரண்டாம் மற்றும் மூன்றாம் நிலை மருத்துவமனை சேர்க்கைக்கு குடும்பத்திற்கு ஆண்டுக்கு ₹5 லட்சம் சுகாதார காப்பீடு வழங்கும் உலகின் மிகப்பெரிய திட்டம்.',
      category: SchemeCategory.health,
      eligibility:
          '• Based on SECC 2011 data\n• BPL households\n• Specific occupational groups',
      eligibilityTamil:
          '• SECC 2011 தரவு அடிப்படையில்\n• BPL குடும்பங்கள்\n• குறிப்பிட்ட தொழில் குழுக்கள்',
      benefits:
          '• ₹5 lakh health cover per family\n• Cashless treatment\n• Pre and post hospitalization covered\n• Covers 1949 medical procedures',
      benefitsTamil:
          '• குடும்பத்திற்கு ₹5 லட்சம் சுகாதார காப்பீடு\n• பணமில்லா சிகிச்சை\n• மருத்துவமனை சேர்க்கைக்கு முன் மற்றும் பின் செலவுகள்\n• 1949 மருத்துவ நடைமுறைகள் உள்ளடக்கியது',
      applyLink: 'https://pmjay.gov.in',
      isCentral: true,
      tags: ['health', 'insurance', 'Ayushman', 'central', 'BPL'],
    ),

    SchemeModel(
      id: 'health_004',
      name: 'Janani Suraksha Yojana',
      nameTamil: 'ஜனனி சுரக்ஷா யோஜனா',
      description:
          'Safe motherhood intervention to reduce maternal and infant mortality by promoting institutional delivery among poor pregnant women.',
      descriptionTamil:
          'ஏழை கர்ப்பிணி பெண்களிடையே நிறுவன பிரசவத்தை ஊக்குவிப்பதன் மூலம் தாய் மற்றும் குழந்தை இறப்பை குறைக்கும் பாதுகாப்பான தாய்மை திட்டம்.',
      category: SchemeCategory.health,
      eligibility:
          '• Pregnant women from BPL households\n• Age 19+ years\n• For first two live births',
      eligibilityTamil:
          '• BPL குடும்பங்களில் கர்ப்பிணி பெண்கள்\n• வயது 19+\n• முதல் இரண்டு உயிருடன் பிறக்கும் குழந்தைகளுக்கு',
      benefits:
          '• ₹1400 (rural) / ₹1000 (urban) cash incentive\n• Free delivery at government hospital\n• Free medicines and tests',
      benefitsTamil:
          '• ₹1400 (கிராமம்) / ₹1000 (நகரம்) பண ஊக்கம்\n• அரசு மருத்துவமனையில் இலவச பிரசவம்\n• இலவச மருந்துகள் மற்றும் பரிசோதனைகள்',
      applyLink: 'https://nhm.gov.in',
      isCentral: true,
      tags: ['health', 'maternal', 'pregnancy', 'delivery', 'women', 'central'],
      targetGender: 'female',
      minAge: 19,
    ),

    SchemeModel(
      id: 'health_005',
      name: 'Kalaignar Unavagam (₹5 Meal Scheme)',
      nameTamil: 'கலைஞர் உணவகம் (₹5 சோறு திட்டம்)',
      description:
          'Tamil Nadu\'s popular scheme providing nutritious meals at just ₹5 at government canteens across the state.',
      descriptionTamil:
          'மாநிலம் முழுவதும் அரசு சாப்பாட்டு கடைகளில் வெறும் ₹5 க்கு சத்தான உணவு வழங்கும் தமிழ்நாட்டின் பிரபலமான திட்டம்.',
      category: SchemeCategory.health,
      eligibility:
          '• Any person in Tamil Nadu\n• No income restriction\n• Available at 400+ Kalaignar Unavagam centres',
      eligibilityTamil:
          '• தமிழ்நாட்டில் உள்ள எந்த நபரும்\n• வருமான கட்டுப்பாடு இல்லை\n• 400+ கலைஞர் உணவகம் மையங்களில் கிடைக்கும்',
      benefits:
          '• Breakfast for ₹5\n• Lunch for ₹5\n• Nutritious food at affordable price\n• Available 7 days a week',
      benefitsTamil:
          '• ₹5 க்கு காலை உணவு\n• ₹5 க்கு மதிய உணவு\n• கட்டுப்படியாகும் விலையில் சத்தான உணவு\n• வாரம் 7 நாட்களும் கிடைக்கும்',
      applyLink: 'https://www.tn.gov.in',
      isCentral: false,
      tags: ['health', 'food', 'meal', 'nutrition', 'canteen', 'tn'],
    ),

    // ─── EMPLOYMENT SCHEMES ────────────────────────────────────────────────────

    SchemeModel(
      id: 'emp_001',
      name: 'MGNREGS (Mahatma Gandhi Rural Employment)',
      nameTamil: 'மகாத்மா காந்தி தேசிய ஊரக வேலை உத்தரவாதம்',
      description:
          'Central government scheme guaranteeing 100 days of wage employment to rural households in a financial year.',
      descriptionTamil:
          'ஒரு நிதியாண்டில் கிராமப்புற குடும்பங்களுக்கு 100 நாட்கள் கூலி வேலை உத்தரவாதம் அளிக்கும் மத்திய அரசு திட்டம்.',
      category: SchemeCategory.employment,
      eligibility:
          '• Rural households\n• Adult member willing to do unskilled manual work\n• Apply at Gram Panchayat',
      eligibilityTamil:
          '• கிராமப்புற குடும்பங்கள்\n• திறமையற்ற கைப்பணி செய்ய தயாரான பெரியவர்\n• கிராம பஞ்சாயத்தில் விண்ணப்பிக்கவும்',
      benefits:
          '• Minimum 100 days employment per year\n• Daily wages ₹266+ (Tamil Nadu)\n• Unemployment allowance if work not provided\n• Payment within 15 days',
      benefitsTamil:
          '• ஆண்டுக்கு குறைந்தது 100 நாள் வேலை\n• தினசரி ஊதியம் ₹266+ (தமிழ்நாடு)\n• வேலை வழங்கப்படாவிட்டால் வேலையின்மை கொடுப்பனவு\n• 15 நாட்களுக்குள் கட்டணம்',
      applyLink: 'https://nrega.nic.in',
      isCentral: true,
      tags: ['employment', 'rural', 'wage', 'manual work', 'MGNREGS', 'central'],
    ),

    SchemeModel(
      id: 'emp_002',
      name: 'Tamil Nadu Skill Development Corporation',
      nameTamil: 'தமிழ்நாடு திறன் மேம்பாட்டு கழகம்',
      description:
          'Free skill training programs for youth in various trades to improve employability. Provides industry-recognized certificates.',
      descriptionTamil:
          'வேலைவாய்ப்பை மேம்படுத்த இளைஞர்களுக்கு பல்வேறு துறைகளில் இலவச திறன் பயிற்சி திட்டங்கள். தொழில் அங்கீகரிக்கப்பட்ட சான்றிதழ்கள் வழங்கப்படும்.',
      category: SchemeCategory.employment,
      eligibility:
          '• Tamil Nadu youth aged 15-45 years\n• Minimum Class 8 pass\n• Priority for SC/ST, women, differently-abled',
      eligibilityTamil:
          '• 15-45 வயது தமிழ்நாடு இளைஞர்கள்\n• குறைந்தது 8ம் வகுப்பு தேர்ச்சி\n• SC/ST, பெண்கள், மாற்றுத்திறனாளிகளுக்கு முன்னுரிமை',
      benefits:
          '• Free vocational training\n• Certificate recognized by NSDC\n• Job placement assistance\n• Stipend during training',
      benefitsTamil:
          '• இலவச தொழிற்பயிற்சி\n• NSDC அங்கீகரிக்கப்பட்ட சான்றிதழ்\n• வேலைவாய்ப்பு உதவி\n• பயிற்சி நேரத்தில் கல்வி உதவித்தொகை',
      applyLink: 'https://www.tnsdc.in',
      isCentral: false,
      tags: ['employment', 'skill', 'training', 'youth', 'certificate', 'tn'],
      minAge: 15,
      maxAge: 45,
    ),

    SchemeModel(
      id: 'emp_003',
      name: 'PM MUDRA Yojana',
      nameTamil: 'பிரதமர் முத்ரா யோஜனா',
      description:
          'Provides loans up to ₹10 lakh to non-corporate, non-farm small and micro enterprises to help them start or expand business.',
      descriptionTamil:
          'சிறு மற்றும் நுண் வணிகங்களை தொடங்கவும் விரிவுபடுத்தவும் ₹10 லட்சம் வரை கடன் வழங்குகிறது.',
      category: SchemeCategory.employment,
      eligibility:
          '• Any Indian citizen starting small business\n• Self-employed persons\n• Small business owners',
      eligibilityTamil:
          '• சிறு வணிகம் தொடங்கும் எந்த இந்திய குடிமகனும்\n• சுய தொழில் நபர்கள்\n• சிறு வணிக உரிமையாளர்கள்',
      benefits:
          '• Shishu: Up to ₹50,000\n• Kishore: ₹50,001 to ₹5 lakh\n• Tarun: ₹5 lakh to ₹10 lakh\n• No collateral required',
      benefitsTamil:
          '• சிசு: ₹50,000 வரை\n• கிஷோர்: ₹50,001 முதல் ₹5 லட்சம்\n• தருண்: ₹5 லட்சம் முதல் ₹10 லட்சம்\n• ஈட்டயம் தேவையில்லை',
      applyLink: 'https://www.mudra.org.in',
      isCentral: true,
      tags: ['employment', 'business', 'loan', 'self-employed', 'MUDRA', 'central'],
    ),

    SchemeModel(
      id: 'emp_004',
      name: 'PM SVANidhi Scheme',
      nameTamil: 'பிரதமர் SVANidhi திட்டம்',
      description:
          'Working capital loans for street vendors to restart their businesses and help them become digitally literate and financially included.',
      descriptionTamil:
          'தெரு விற்பனையாளர்கள் வணிகத்தை மீண்டும் தொடங்கவும், டிஜிட்டல் மற்றும் நிதி முறைப்படுத்தலில் உள்ளடங்கவும் செயல்மூலதன கடன்கள்.',
      category: SchemeCategory.employment,
      eligibility:
          '• Street vendors in urban areas\n• Should have vending certificate or recommendation from local authority',
      eligibilityTamil:
          '• நகர்ப்புற பகுதிகளில் தெரு விற்பனையாளர்கள்\n• விற்பனை சான்றிதழ் அல்லது உள்ளாட்சி பரிந்துரை இருக்க வேண்டும்',
      benefits:
          '• ₹10,000 initial loan (up to ₹50,000 later)\n• No collateral needed\n• 7% interest subsidy\n• Digital payment incentives',
      benefitsTamil:
          '• ₹10,000 ஆரம்ப கடன் (பின்னர் ₹50,000 வரை)\n• ஈட்டயம் தேவையில்லை\n• 7% வட்டி மானியம்\n• டிஜிட்டல் கட்டண ஊக்கங்கள்',
      applyLink: 'https://pmsvanidhi.mohua.gov.in',
      isCentral: true,
      tags: ['employment', 'street vendor', 'loan', 'business', 'central'],
    ),

    SchemeModel(
      id: 'emp_005',
      name: 'PMEGP (PM Employment Generation Programme)',
      nameTamil: 'பிரதமர் வேலைவாய்ப்பு உருவாக்க திட்டம்',
      description:
          'Provides credit-linked subsidy for setting up micro enterprises in non-farm sector. Aims to generate employment opportunities.',
      descriptionTamil:
          'விவசாயம் அல்லாத துறையில் நுண் நிறுவனங்களை நிறுவ கடன் இணைக்கப்பட்ட மானியம் வழங்குகிறது. வேலைவாய்ப்பு உருவாக்குவதை நோக்கமாக கொண்டது.',
      category: SchemeCategory.employment,
      eligibility:
          '• Age: 18 years and above\n• At least Class 8 pass for projects above ₹10 lakh\n• Self-help groups and institutions also eligible',
      eligibilityTamil:
          '• வயது: 18 மற்றும் அதற்கு மேல்\n• ₹10 லட்சத்திற்கு மேல் திட்டங்களுக்கு குறைந்தது 8ம் வகுப்பு\n• சுய உதவிக் குழுக்கள் மற்றும் நிறுவனங்களும் தகுதியுடையவை',
      benefits:
          '• Subsidy: 15-35% of project cost\n• Maximum project cost: ₹50 lakh (manufacturing), ₹20 lakh (service)\n• Can generate 8.5 lakh jobs annually',
      benefitsTamil:
          '• மானியம்: திட்ட செலவில் 15-35%\n• அதிகபட்ச திட்ட செலவு: ₹50 லட்சம் (உற்பத்தி), ₹20 லட்சம் (சேவை)\n• ஆண்டுக்கு 8.5 லட்சம் வேலைகள் உருவாக்கலாம்',
      applyLink: 'https://www.kviconline.gov.in/pmegpeportal',
      isCentral: true,
      tags: ['employment', 'business', 'subsidy', 'self-employment', 'PMEGP', 'central'],
      minAge: 18,
    ),

    // ─── ADDITIONAL CENTRAL SCHEMES ────────────────────────────────────────────

    SchemeModel(
      id: 'central_001',
      name: 'PM Awas Yojana (Rural)',
      nameTamil: 'பிரதமர் ஆவாஸ் யோஜனா (கிராமம்)',
      description:
          'Housing for all scheme providing financial assistance to rural poor for constructing pucca houses with basic amenities.',
      descriptionTamil:
          'அடிப்படை வசதிகளுடன் கடினமான வீடுகளை கட்ட கிராமப்புற ஏழைகளுக்கு நிதி உதவி வழங்கும் அனைவருக்கும் வீட்டுவசதி திட்டம்.',
      category: SchemeCategory.employment,
      eligibility:
          '• Houseless families from SECC list\n• BPL households without concrete houses\n• Priority for SC/ST, minorities, and women-headed families',
      eligibilityTamil:
          '• SECC பட்டியலில் உள்ள வீடற்ற குடும்பங்கள்\n• கான்கிரீட் வீடு இல்லாத BPL குடும்பங்கள்\n• SC/ST, சிறுபான்மையினர், பெண் தலைமை குடும்பங்களுக்கு முன்னுரிமை',
      benefits:
          '• ₹1.2 lakh (plains) / ₹1.3 lakh (hills) per unit\n• Free LPG and electricity connection\n• 90 days MGNREGS wage support',
      benefitsTamil:
          '• ₹1.2 லட்சம் (சமவெளி) / ₹1.3 லட்சம் (மலை) யூனிட்டுக்கு\n• இலவச LPG மற்றும் மின்சார இணைப்பு\n• 90 நாட்கள் MGNREGS ஊதிய ஆதரவு',
      applyLink: 'https://pmayg.nic.in',
      isCentral: true,
      tags: ['housing', 'home', 'central', 'rural', 'construction'],
    ),

    SchemeModel(
      id: 'central_002',
      name: 'Jan Dhan Yojana',
      nameTamil: 'ஜன் தன் யோஜனா',
      description:
          'National financial inclusion program ensuring access to financial services — savings, remittance, credit, insurance, and pension at affordable cost.',
      descriptionTamil:
          'சேமிப்பு, அனுப்புதல், கடன், காப்பீடு மற்றும் ஓய்வூதியம் போன்ற நிதி சேவைகளை கட்டுப்படியாகும் விலையில் உறுதி செய்யும் தேசிய நிதி உள்ளடக்கல் திட்டம்.',
      category: SchemeCategory.employment,
      eligibility:
          '• Any Indian citizen above 10 years\n• No minimum balance required\n• Only one account per person',
      eligibilityTamil:
          '• 10 வயதுக்கு மேல் எந்த இந்திய குடிமகனும்\n• குறைந்தபட்ச இருப்பு தேவையில்லை\n• ஒரு நபருக்கு ஒரே ஒரு கணக்கு மட்டும்',
      benefits:
          '• Zero balance savings account\n• RuPay debit card free\n• ₹2 lakh accident insurance\n• ₹30,000 life insurance (for eligible)',
      benefitsTamil:
          '• ஜீரோ பேலன்ஸ் சேமிப்பு கணக்கு\n• இலவச RuPay டெபிட் கார்டு\n• ₹2 லட்சம் விபத்து காப்பீடு\n• ₹30,000 உயிர் காப்பீடு (தகுதியுடையவர்களுக்கு)',
      applyLink: 'https://pmjdy.gov.in',
      isCentral: true,
      tags: ['banking', 'financial', 'insurance', 'central', 'Jan Dhan'],
    ),

    SchemeModel(
      id: 'central_003',
      name: 'Atal Pension Yojana',
      nameTamil: 'அடல் பென்ஷன் யோஜனா',
      description:
          'Government pension scheme for unorganized sector workers to provide them a defined pension benefit on retirement.',
      descriptionTamil:
          'ஓய்வு பெற்ற பிறகு நிர்ணயிக்கப்பட்ட ஓய்வூதிய சலுகை வழங்க அமைப்பு சாராத துறை தொழிலாளர்களுக்கான அரசு ஓய்வூதிய திட்டம்.',
      category: SchemeCategory.employment,
      eligibility:
          '• Age: 18-40 years\n• Indian citizen\n• Must have a savings bank account',
      eligibilityTamil:
          '• வயது: 18-40 ஆண்டுகள்\n• இந்திய குடிமகன்\n• சேமிப்பு வங்கி கணக்கு இருக்க வேண்டும்',
      benefits:
          '• Monthly pension ₹1000 to ₹5000 after age 60\n• Government co-contributes 50% (up to ₹1000/year)\n• Spouse gets pension on death of subscriber',
      benefitsTamil:
          '• 60 வயதிற்கு பிறகு மாதம் ₹1000 முதல் ₹5000 ஓய்வூதியம்\n• அரசு 50% பங்களிக்கிறது (ஆண்டுக்கு ₹1000 வரை)\n• சந்தாதாரர் இறந்தால் வாழ்க்கைத் துணைவர்க்கு ஓய்வூதியம்',
      applyLink: 'https://npscra.nsdl.co.in',
      isCentral: true,
      tags: ['pension', 'retirement', 'central', 'APY', 'unorganised'],
      minAge: 18,
      maxAge: 40,
    ),

    SchemeModel(
      id: 'schol_006',
      name: 'Inspira Scholarship for Minority Students',
      nameTamil: 'சிறுபான்மையினர் மாணவர்களுக்கான இன்ஸ்பிரா உதவித்தொகை',
      description:
          'Pre-matric and post-matric scholarships for minority community students to encourage their education and economic upliftment.',
      descriptionTamil:
          'சிறுபான்மை சமூக மாணவர்களின் கல்வி மற்றும் பொருளாதார முன்னேற்றத்தை ஊக்குவிக்க பிரி-மெட்ரிக் மற்றும் பிந்தைய மெட்ரிக் உதவித்தொகைகள்.',
      category: SchemeCategory.scholarship,
      eligibility:
          '• Minority community students (Muslim, Christian, Sikh, Buddhist, Jain, Zoroastrian)\n• Annual family income below ₹2 lakh',
      eligibilityTamil:
          '• சிறுபான்மை சமூக மாணவர்கள் (முஸ்லீம், கிறிஸ்தவ, சீக்கிய, பௌத்த, ஜைன, ஜொரோஸ்திரியன்)\n• குடும்ப வருமானம் ₹2 லட்சத்திற்கு கீழ்',
      benefits:
          '• Pre-Matric: ₹10,000 per year\n• Post-Matric: ₹25,000+ per year\n• Merit-cum-Means: up to ₹30,000/year',
      benefitsTamil:
          '• பிரி-மெட்ரிக்: ஆண்டுக்கு ₹10,000\n• பிந்தைய மெட்ரிக்: ஆண்டுக்கு ₹25,000+\n• மெரிட்-கம்-மீன்ஸ்: ஆண்டுக்கு ₹30,000 வரை',
      applyLink: 'https://scholarships.gov.in',
      isCentral: true,
      tags: ['scholarship', 'minority', 'student', 'central'],
      forStudent: true,
      targetCastes: ['Minority'],
      maxIncome: 200000,
    ),

    SchemeModel(
      id: 'emp_006',
      name: 'PM Vishwakarma Yojana',
      nameTamil: 'பிரதமர் விஸ்வகர்மா யோஜனா',
      description:
          'Support scheme for traditional artisans and craftspeople (carpenters, blacksmiths, potters, etc.) with credit, training, and digital support.',
      descriptionTamil:
          'பாரம்பரிய கலைஞர்கள் மற்றும் கைவினைஞர்களுக்கு (தச்சன், கொல்லன், குயவன் போன்றவர்) கடன், பயிற்சி மற்றும் டிஜிட்டல் ஆதரவு.',
      category: SchemeCategory.employment,
      eligibility:
          '• Traditional artisans in 18 specified trades\n• Self-employed, not in organized sector\n• Age: 18+ years',
      eligibilityTamil:
          '• 18 குறிப்பிட்ட துறைகளில் பாரம்பரிய கலைஞர்கள்\n• சுய தொழில், அமைப்பு துறையில் இல்லாதவர்\n• வயது: 18+',
      benefits:
          '• PM Vishwakarma Certificate\n• ₹15,000 toolkit incentive\n• Collateral-free loan up to ₹3 lakh at 5%\n• Skill training with ₹500/day stipend',
      benefitsTamil:
          '• PM விஸ்வகர்மா சான்றிதழ்\n• ₹15,000 கருவிகள் ஊக்கம்\n• 5% வட்டியில் ₹3 லட்சம் வரை ஈட்டயமற்ற கடன்\n• ₹500/நாள் கல்வி உதவித்தொகையுடன் திறன் பயிற்சி',
      applyLink: 'https://pmvishwakarma.gov.in',
      isCentral: true,
      tags: ['employment', 'artisan', 'craft', 'skill', 'loan', 'central'],
      minAge: 18,
    ),

    SchemeModel(
      id: 'health_006',
      name: 'National Health Mission (NHM)',
      nameTamil: 'தேசிய சுகாதார இயக்கம்',
      description:
          'Comprehensive healthcare support for rural populations — free medicines, diagnostics, maternal care, child health, and disease control.',
      descriptionTamil:
          'கிராமப்புற மக்களுக்கு விரிவான சுகாதார ஆதரவு — இலவச மருந்துகள், நோயறிதல், தாய் சுகாதாரம், குழந்தை ஆரோக்கியம் மற்றும் நோய் கட்டுப்பாடு.',
      category: SchemeCategory.health,
      eligibility:
          '• All citizens, especially rural and vulnerable populations\n• Priority for women and children',
      eligibilityTamil:
          '• அனைத்து குடிமக்கள், குறிப்பாக கிராமப்புற மற்றும் பாதிக்கப்படக்கூடிய மக்கள்\n• பெண்கள் மற்றும் குழந்தைகளுக்கு முன்னுரிமை',
      benefits:
          '• Free OPD services at PHC/CHC\n• Free essential medicines\n• Free diagnostics\n• ASHA worker support',
      benefitsTamil:
          '• PHC/CHC இல் இலவச OPD சேவைகள்\n• இலவச அத்தியாவசிய மருந்துகள்\n• இலவச நோயறிதல்\n• ஆஷா தொழிலாளர் ஆதரவு',
      applyLink: 'https://nhm.gov.in',
      isCentral: true,
      tags: ['health', 'medical', 'rural', 'NHM', 'free medicine', 'central'],
    ),

    SchemeModel(
      id: 'farm_007',
      name: 'Soil Health Card Scheme',
      nameTamil: 'மண் ஆரோக்கிய அட்டை திட்டம்',
      description:
          'Free soil testing and health cards for farmers with crop-wise nutrient recommendations to improve soil health and crop yield.',
      descriptionTamil:
          'மண் ஆரோக்கியம் மற்றும் பயிர் மகசூலை மேம்படுத்த பயிர்வாரி ஊட்டச்சத்து பரிந்துரைகளுடன் விவசாயிகளுக்கு இலவச மண் பரிசோதனை மற்றும் ஆரோக்கிய அட்டைகள்.',
      category: SchemeCategory.farmer,
      eligibility:
          '• All farmers with agricultural land in India\n• Apply at nearest Krishi Vigyan Kendra or Agriculture Dept',
      eligibilityTamil:
          '• இந்தியாவில் விவசாய நிலம் உள்ள அனைத்து விவசாயிகளும்\n• நிகட்டமான கிருஷி விஞ்ஞான கேந்திர அல்லது விவசாய துறையில் விண்ணப்பிக்கவும்',
      benefits:
          '• Free soil testing every 2 years\n• Nutrient deficiency report\n• Fertilizer recommendations to save cost\n• Improves crop yield by 10-15%',
      benefitsTamil:
          '• 2 ஆண்டுகளுக்கு ஒருமுறை இலவச மண் பரிசோதனை\n• ஊட்டச்சத்து குறைபாடு அறிக்கை\n• செலவு குறைக்க உர பரிந்துரைகள்\n• பயிர் மகசூலை 10-15% மேம்படுத்துகிறது',
      applyLink: 'https://soilhealth.dac.gov.in',
      isCentral: true,
      tags: ['farmer', 'soil', 'testing', 'agriculture', 'central'],
      forFarmer: true,
    ),

    SchemeModel(
      id: 'edu_005',
      name: 'Mid Day Meal Scheme',
      nameTamil: 'நண்பகல் உணவு திட்டம்',
      description:
          'Free cooked nutritious meals to school children in government and government-aided schools to improve enrolment, retention, and nutrition.',
      descriptionTamil:
          'சேர்க்கை, தக்கவைப்பு மற்றும் ஊட்டச்சத்தை மேம்படுத்த அரசு மற்றும் அரசு உதவி பெறும் பள்ளிகளில் பள்ளி குழந்தைகளுக்கு இலவச சமைத்த சத்தான உணவு.',
      category: SchemeCategory.education,
      eligibility:
          '• Students in government/aided schools from Class 1 to 8',
      eligibilityTamil:
          '• 1 முதல் 8 வகுப்பு வரை அரசு/அரசு உதவி பெறும் பள்ளிகளில் மாணவர்கள்',
      benefits:
          '• Free hot cooked meal daily\n• Minimum calorie content ensured\n• Protein and micronutrients included\n• Cooked by local women SHGs',
      benefitsTamil:
          '• தினமும் இலவச சுடச்சுட சமைத்த உணவு\n• குறைந்தபட்ச கலோரி உள்ளடக்கம் உறுதி\n• புரதம் மற்றும் நுண்ணூட்டச்சத்துக்கள் உள்ளடங்கியது\n• உள்ளூர் பெண்கள் SHG வழி சமைக்கப்படுகிறது',
      applyLink: 'https://middaymeal.tn.gov.in/pages/about',
      isCentral: true,
      tags: ['education', 'food', 'meal', 'school', 'student', 'central'],
      forStudent: true,
      minAge: 5,
      maxAge: 14,
    ),

    // ─── NEW EXPANDED AUTHORITATIVE TAMIL NADU & CENTRAL SCHEMES ──────────────

    SchemeModel(
      id: 'edu_006',
      name: 'Tamil Pudhalvan Scheme',
      nameTamil: 'தமிழ் புதல்வன் திட்டம்',
      description:
          'Monthly financial assistance of ₹1,000 for boy students who studied in Tamil Nadu government schools from Class 6 to 12 and enrolled in higher education.',
      descriptionTamil:
          '6 முதல் 12 ஆம் வகுப்பு வரை அரசுப் பள்ளிகளில் பயின்று உயர்கல்வியில் சேரும் மாணவர்களுக்கு மாதம் ₹1,000 வழங்கும் அரசுத் திட்டம்.',
      category: SchemeCategory.education,
      department: 'Department of Higher Education, Government of Tamil Nadu',
      governmentLevel: 'Tamil Nadu',
      eligibility:
          '• Male students resident of Tamil Nadu\n• Studied in TN Government Schools from 6th to 12th standard\n• Enrolled in recognized Undergraduate, Diploma, or ITI programs',
      eligibilityTamil:
          '• தமிழ்நாட்டில் 6 முதல் 12-ம் வகுப்பு வரை அரசு பள்ளியில் படித்த மாணவ மாணவர்கள்\n• கல்லூரி, பாலிடெக்னிக் அல்லது ஐ.டி.ஐ.யில் சேர்ந்திருக்க வேண்டும்',
      benefits:
          '• ₹1,000 per month deposited directly to student bank account\n• Encourages higher education among young men\n• Book and study allowance support',
      benefitsTamil:
          '• மாதம் ₹1,000 மாணவரின் வங்கிக் கணக்கில் நேரடியாக செலுத்தப்படுகிறது\n• உயர்கல்வி செலவுகளுக்கான ஆதரவு',
      applyLink: 'https://www.tamilpudhalvan.tn.gov.in',
      officialSourceUrl: 'https://www.tn.gov.in/scheme/data_view/1006',
      requiredDocuments: [
        'Aadhaar Card',
        'School Study / TC Certificate (Class 6-12 Govt School)',
        'College Admission Fee Receipt / Student ID',
        'Student Savings Bank Account Passbook',
      ],
      applicationProcess:
          'Apply via the college nodal officer on the Tamil Pudhalvan portal (www.tamilpudhalvan.tn.gov.in) with School EMIS number.',
      isCentral: false,
      tags: ['education', 'student', 'boy', 'college', 'stipend', 'tamil pudhalvan'],
      targetGender: 'male',
      forStudent: true,
      minAge: 17,
      maxAge: 25,
      lastUpdated: DateTime(2026, 8, 15),
    ),

    SchemeModel(
      id: 'wom_001',
      name: 'Kalaignar Magalir Urimai Thittam (KMUT)',
      nameTamil: 'கலைஞர் மகளிர் உரிமைத் திட்டம்',
      description:
          'Landmark basic income entitlement of ₹1,000 per month provided directly to eligible women heads of families across Tamil Nadu.',
      descriptionTamil:
          'குடும்பத் தலைவிகளுக்கு மாதம் ₹1,000 அடிப்படை உரிமைத் தொகையாக வங்கி கணக்கில் வழங்கும் வரலாற்று சிறப்புமிக்க திட்டம்.',
      category: SchemeCategory.women,
      department: 'Special Programme Implementation Department, Tamil Nadu',
      governmentLevel: 'Tamil Nadu',
      eligibility:
          '• Woman head of family residing in Tamil Nadu\n• Age 21 years and above\n• Family annual income below ₹2,50,000\n• Electricity consumption below 3,600 units/year\n• Landholding less than 5 acres (dryland) or 2.5 acres (wetland)',
      eligibilityTamil:
          '• தமிழ்நாட்டில் வசிக்கும் 21 வயது பூர்த்தியடைந்த குடும்பத் தலைவிகள்\n• குடும்ப ஆண்டு வருமானம் ₹2.5 லட்சத்திற்குள் இருக்க வேண்டும்\n• ஆண்டு மின்நுகர்வு 3600 யூனிட்டிற்குள் இருக்க வேண்டும்\n• 5 ஏக்கர் நன்செய் அல்லது 2.5 ஏக்கர் புன்செய் நிலத்திற்கு குறைவாக இருக்க வேண்டும்',
      benefits:
          '• ₹1,000 per month transferred directly via DBT into bank accounts\n• Economic independence and financial security for homemakers',
      benefitsTamil:
          '• மாதம் ₹1,000 நேரடி பணப் பரிமாற்றம் (DBT)\n• பெண்களின் பொருளாதார சுதந்திரம் மற்றும் குடும்ப மேம்பாடு',
      applyLink: 'https://kmut.tn.gov.in',
      officialSourceUrl: 'https://kmut.tn.gov.in/guidelines',
      requiredDocuments: [
        'Aadhaar Card',
        'Smart Ration Card (Family Card)',
        'Electricity Consumer Bill Number',
        'Aadhaar Linked Bank Passbook',
      ],
      applicationProcess:
          'Submit application at special ward camps or nearest e-Sevai / Revenue Taluk office.',
      isCentral: false,
      tags: ['women', 'financial assistance', 'kmut', 'magalir urimai', 'monthly allowance'],
      targetGender: 'female',
      minAge: 21,
      maxIncome: 250000,
      lastUpdated: DateTime(2026, 7, 20),
    ),

    SchemeModel(
      id: 'wom_002',
      name: 'Dr. Muthulakshmi Reddy Maternity Benefit Scheme',
      nameTamil: 'டாக்டர் முத்துலட்சுமி ரெட்டி மகப்பேறு நிதி உதவித் திட்டம்',
      description:
          'Comprehensive financial assistance of ₹18,000 and 2 Amma Nutrition Kits given to poor pregnant women to ensure institutional deliveries and maternal health.',
      descriptionTamil:
          'ஏழை கர்ப்பிணிப் பெண்களுக்கு ₹18,000 நிதி உதவி மற்றும் 2 அம்மா ஊட்டச்சத்து பெட்டகம் வழங்கும் உன்னத திட்டம்.',
      category: SchemeCategory.women,
      department: 'Health and Family Welfare Department, Government of Tamil Nadu',
      governmentLevel: 'Tamil Nadu',
      eligibility:
          '• Pregnant women resident of Tamil Nadu\n• Minimum age 19 years\n• BPL / Low-income family (Annual income below ₹1,20,000)\n• Up to first two deliveries only',
      eligibilityTamil:
          '• தமிழ்நாட்டில் 19 வயது பூர்த்தியடைந்த கர்ப்பிணி தாய்மார்கள்\n• வறுமைக் கோட்டிற்கு கீழ் உள்ள குடும்பங்கள் (வருமானம் ₹1.2 லட்சத்திற்குள்)\n• முதல் இரண்டு பிரசவங்களுக்கு மட்டும் பொருந்தும்',
      benefits:
          '• ₹14,000 cash disbursed in 5 installments directly into bank account\n• 2 Amma Nutrition Kits worth ₹4,000 containing health supplements',
      benefitsTamil:
          '• 5 தவணைகளில் ₹14,000 ரொக்க உதவி\n• ₹4,000 மதிப்புள்ள 2 ஊட்டச்சத்து பெட்டகங்கள் (சத்துமாவு, இரும்புச்சத்து டானிக்)',
      applyLink: 'https://picme.tn.gov.in',
      officialSourceUrl: 'https://www.nhm.tn.gov.in/mrmbs',
      requiredDocuments: [
        'Mother-Child Protection Card (RCH / PICME ID)',
        'Aadhaar Card of Mother & Husband',
        'Income Certificate / Ration Card',
        'Bank Account Passbook (Aadhaar linked)',
      ],
      applicationProcess:
          'Register pregnancy with the local Village Health Nurse (VHN) or Urban Primary Health Centre within 12 weeks of pregnancy to obtain PICME registration.',
      isCentral: false,
      tags: ['women', 'maternity', 'pregnancy', 'health', 'mother', 'nutrition kit'],
      targetGender: 'female',
      minAge: 19,
      maxIncome: 120000,
      lastUpdated: DateTime(2026, 6, 10),
    ),

    SchemeModel(
      id: 'farm_003',
      name: 'CM Solar Powered Pump Scheme',
      nameTamil: 'முதலமைச்சரின் சூரியசக்தி பம்புசெட் திட்டம்',
      description:
          'Provides 70% capital subsidy to farmers for setting up 5 HP, 7.5 HP, and 10 HP solar-powered agricultural pumps with micro-irrigation.',
      descriptionTamil:
          'விவசாயிகளுக்கு 70% மானியத்தில் 5, 7.5 மற்றும் 10 குதிரைத்திறன் கொண்ட சூரியசக்தி பம்புசெட்டுகள் அமைக்கும் திட்டம்.',
      category: SchemeCategory.farmer,
      department: 'Department of Agricultural Engineering, Government of Tamil Nadu',
      governmentLevel: 'Tamil Nadu',
      eligibility:
          '• Farmers owning agricultural land with safe borewell/openwell source\n• Ready to install micro-irrigation (Drip/Sprinkler)\n• Priority to small and marginal farmers, SC/ST farmers',
      eligibilityTamil:
          '• பாசன நீர் ஆதாரம் மற்றும் சொந்த விவசாய நிலம் உள்ள விவசாயிகள்\n• நுண்ணீர்ப் பாசனம் அமைக்க ஒப்புக்கொள்ளும் விவசாயிகள்\n• சிறு, குறு மற்றும் ஆதிதிராவிட விவசாயிகளுக்கு முன்னுரிமை',
      benefits:
          '• 70% government subsidy (40% State + 30% Central PM-KUSUM)\n• Uninterrupted daytime power for irrigation\n• Zero electricity bills for agriculture',
      benefitsTamil:
          '• 70% வரை அரசு மானியம்\n• பகல் நேரத்தில் தடையற்ற பாசன மின்சாரம்\n• பூஜ்ஜிய மின் கட்டணம்',
      applyLink: 'https://tnsolarpumps.in',
      officialSourceUrl: 'https://aed.tn.gov.in',
      requiredDocuments: [
        'Patta & Chitta of agricultural land',
        'Aadhaar Card',
        'Groundwater Yield Certificate / Well Certificate',
        'Small/Marginal Farmer Certificate',
      ],
      applicationProcess:
          'Apply online at Uzhavan App or contact the Executive Engineer, Agricultural Engineering Department in your district.',
      isCentral: false,
      tags: ['farmer', 'solar pump', 'irrigation', 'agriculture', 'subsidy', 'kusum'],
      forFarmer: true,
      minAge: 21,
      lastUpdated: DateTime(2026, 5, 12),
    ),

    SchemeModel(
      id: 'ent_001',
      name: 'NEEDS Scheme (New Entrepreneur-cum-Enterprise Development)',
      nameTamil: 'நீட்ஸ் திட்டம் (புதிய தொழில்முனைவோர் தொழில் நிறுவனம் மேம்பாடு)',
      description:
          'Assists educated first-generation youth in setting up manufacturing or service enterprises with a 25% capital subsidy up to ₹75 Lakhs and 3% interest rebate.',
      descriptionTamil:
          'பட்டதாரி இளைஞர்கள் தொழில் தொடங்க 25% மானியத்துடன் (ரூ. 75 லட்சம் வரை) மற்றும் 3% வட்டி குறைப்புடன் கடன் வழங்கும் திட்டம்.',
      category: SchemeCategory.entrepreneurship,
      department: 'MSME Department, Government of Tamil Nadu',
      governmentLevel: 'Tamil Nadu',
      eligibility:
          '• First-generation entrepreneur with Degree, Diploma, or ITI\n• Age between 21 and 35 years (up to 45 for SC/ST/MBC/BC/Women/Differently Abled)\n• Resident of Tamil Nadu for minimum 3 years\n• Project cost between ₹10 Lakhs and ₹5 Crores',
      eligibilityTamil:
          '• பட்டயப்படிப்பு, பட்டம் அல்லது ஐ.டி.ஐ தேர்ச்சி பெற்ற முதல் தலைமுறை தொழில் முனைவோர்\n• வயது 21 முதல் 35 வரை (பெண்கள்/பிற்படுத்தப்பட்டோர்/மாற்றுத்திறனாளிகளுக்கு 45 வரை)\n• திட்ட மதிப்பீடு ₹10 லட்சம் முதல் ₹5 கோடி வரை',
      benefits:
          '• 25% capital subsidy of project cost (Max ₹75 Lakhs)\n• 3% interest subvention for the entire repayment period\n• Entrepreneurship development training',
      benefitsTamil:
          '• 25% திட்ட முதலீட்டு மானியம் (அதிகபட்சம் ₹75 லட்சம் வரை)\n• 3% வட்டி மானியம்\n• அரசு வழங்கும் இலவச தொழில் முனைவோர் பயிற்சி',
      applyLink: 'https://www.msmeonline.tn.gov.in/needs/',
      officialSourceUrl: 'https://cms.tn.gov.in/sites/default/files/go/msme_e_28_2022.pdf',
      requiredDocuments: [
        'Educational Qualification / Degree / Diploma Certificate',
        'Detailed Project Report (DPR)',
        'Aadhaar Card & Community Certificate',
        'Land / Building Rental Agreement or Quotations for Machinery',
      ],
      applicationProcess:
          'Apply online on msmeonline.tn.gov.in and attend the District Industries Centre (DIC) interview.',
      isCentral: false,
      tags: ['entrepreneurship', 'business', 'startup', 'subsidy', 'msme', 'needs'],
      minAge: 21,
      maxAge: 45,
      lastUpdated: DateTime(2026, 6, 25),
    ),

    SchemeModel(
      id: 'emp_003',
      name: 'UYEGP (Unemployed Youth Employment Generation Programme)',
      nameTamil: 'வேலைவாய்ப்பற்ற இளைஞர்களுக்கான வேலைவாய்ப்பு உருவாக்கும் திட்டம்',
      description:
          'Empowers unemployed youth to launch micro-enterprises in manufacturing, service, or business sectors with 25% state government subsidy.',
      descriptionTamil:
          'படித்த வேலைவாய்ப்பற்ற இளைஞர்கள் சிறு தொழில் தொடங்க 25% அரசு மானியத்துடன் வங்கிக் கடன் வழங்கும் திட்டம்.',
      category: SchemeCategory.employment,
      department: 'Department of Industries & Commerce (DIC), Tamil Nadu',
      governmentLevel: 'Tamil Nadu',
      eligibility:
          '• Minimum 8th standard pass\n• Age 18 to 35 years (up to 45 years for Special Categories / Women / BC / MBC / SC / ST)\n• Family annual income not exceeding ₹5,00,000\n• Manufacturing up to ₹15L, Service up to ₹5L, Business up to ₹5L',
      eligibilityTamil:
          '• 8-ஆம் வகுப்பு தேர்ச்சி பெற்றவர்கள்\n• வயது 18 முதல் 35 வரை (பெண்கள்/சிறப்புப் பிரிவினருக்கு 45 வயது வரை)\n• குடும்ப ஆண்டு வருமானம் ₹5 லட்சத்திற்குள் இருக்க வேண்டும்',
      benefits:
          '• 25% government subsidy on project cost (up to ₹1.25 Lakhs for Business / ₹3.75 Lakhs for Manufacturing)\n• Easy bank loans with minimal promoter contribution',
      benefitsTamil:
          '• திட்ட மதிப்பீட்டில் 25% அரசு மானியம்\n• வங்கிக் கடன் வசதி மற்றும் வழிகாட்டுதல்',
      applyLink: 'https://www.msmeonline.tn.gov.in/uyegp/',
      officialSourceUrl: 'https://www.msmeonline.tn.gov.in',
      requiredDocuments: [
        'Aadhaar Card',
        'School Transfer Certificate / 8th/10th Mark Sheet',
        'Community Certificate & Income Certificate',
        'Project Quotation from vendor',
      ],
      applicationProcess:
          'Submit application online at msmeonline.tn.gov.in and appear for task force interview at your District Industries Centre (DIC).',
      isCentral: false,
      tags: ['employment', 'business loan', 'subsidy', 'uyegp', 'unemployed', 'self employed'],
      minAge: 18,
      maxAge: 45,
      maxIncome: 500000,
      lastUpdated: DateTime(2026, 7, 1),
    ),

    SchemeModel(
      id: 'ent_002',
      name: 'Annal Ambedkar Business Champions Scheme (AABCS)',
      nameTamil: 'அண்ணல் அம்பேத்கர் தொழில் முன்னோடிகள் திட்டம்',
      description:
          'Special affirmative promotion scheme providing 35% capital subsidy up to ₹1.5 Crores and 6% interest subsidy for SC/ST entrepreneurs in Tamil Nadu.',
      descriptionTamil:
          'பட்டியலின மற்றும் பழங்குடியின தொழில் முனைவோருக்கு 35% மூலதன மானியம் மற்றும் 6% வட்டி மானியத்துடன் தொழில் கடன் வழங்கும் திட்டம்.',
      category: SchemeCategory.entrepreneurship,
      department: 'MSME Department, Government of Tamil Nadu',
      governmentLevel: 'Tamil Nadu',
      eligibility:
          '• SC or ST community individuals, partnerships, or private limited companies with 100% SC/ST equity\n• Age 18 and above\n• Manufacturing, service, or commercial vehicle projects',
      eligibilityTamil:
          '• ஆதிதிராவிடர் (SC) அல்லது பழங்குடியினர் (ST) வகுப்பைச் சேர்ந்த தொழில்முனைவோர்\n• வயது 18-க்கு மேல்\n• உற்பத்தி, சேவை அல்லது வணிக வாகனங்கள் வாங்குவதற்கு பொருந்தும்',
      benefits:
          '• 35% direct capital investment subsidy (Maximum ₹1.5 Crore)\n• 6% interest rebate on bank loans for the tenure\n• Technical handholding and training',
      benefitsTamil:
          '• 35% அரசு மானியம் (அதிகபட்சம் ₹1.5 கோடி வரை)\n• 6% வட்டி மானியம்\n• இலவச தொழில்முனைவோர் பயிற்சி',
      applyLink: 'https://www.msmeonline.tn.gov.in/aabcs/',
      officialSourceUrl: 'https://www.msmeonline.tn.gov.in',
      requiredDocuments: [
        'Aadhaar Card',
        'Community Certificate (SC/ST)',
        'Educational Proof / Degree / Diploma',
        'Detailed Project Quotation and Bank Feasibility Report',
      ],
      applicationProcess:
          'Apply through MSME online portal and submit documents to the General Manager, District Industries Centre (DIC).',
      isCentral: false,
      tags: ['entrepreneurship', 'sc', 'st', 'subsidy', 'business', 'aabcs'],
      targetCastes: ['SC', 'ST'],
      minAge: 18,
      lastUpdated: DateTime(2026, 6, 18),
    ),

    SchemeModel(
      id: 'soc_001',
      name: 'Old Age Pension Scheme (OAP)',
      nameTamil: 'முதியோர் உதவித்தொகை திட்டம் (OAP)',
      description:
          'Monthly social security pension of ₹1,200 provided to destitute elderly persons aged 60 and above living in Tamil Nadu.',
      descriptionTamil:
          'ஆதரவற்ற 60 வயதுக்கு மேற்பட்ட முதியோருக்கு மாதம் ₹1,200 ஓய்வூதியம் வழங்கும் சமூகப் பாதுகாப்புத் திட்டம்.',
      category: SchemeCategory.socialSecurity,
      department: 'Revenue & Disaster Management Department, Government of Tamil Nadu',
      governmentLevel: 'Tamil Nadu',
      eligibility:
          '• Resident of Tamil Nadu aged 60 years or above\n• Destitute person without regular income or breadwinning adult child\n• Family annual income below ₹1,00,000\n• Does not own fixed assets exceeding ₹1,00,000',
      eligibilityTamil:
          '• தமிழ்நாட்டில் வசிக்கும் 60 வயது நிரம்பிய முதியவர்கள்\n• போதிய வருமானம் மற்றும் ஆதரவற்ற நிலை\n• குடும்ப ஆண்டு வருமானம் ₹1 லட்சத்திற்குள்',
      benefits:
          '• ₹1,200 per month deposited directly into bank or post office account\n• Free supply of 20 kg rice per month\n• Free dhotis and sarees during Pongal and Deepavali festivals',
      benefitsTamil:
          '• மாதம் ₹1,200 நேரடி வங்கி ஓய்வூதியம்\n• மாதம் 20 கிலோ இலவச அரிசி\n• பொங்கல் மற்றும் தீபாவளிக்கு இலவச வேட்டி, சேலைகள்',
      applyLink: 'https://tnesevai.tn.gov.in',
      officialSourceUrl: 'https://www.tn.gov.in/scheme/data_view/1004',
      requiredDocuments: [
        'Aadhaar Card',
        'Age Proof / Birth Certificate / Voter ID Card',
        'Income & Destitute Certificate from VAO/Tahsildar',
        'Bank or Post Office Savings Passbook',
      ],
      applicationProcess:
          'Apply at your nearest e-Sevai centre or submit form directly to the Special Tahsildar (Social Security Scheme).',
      isCentral: false,
      tags: ['social security', 'senior citizen', 'old age pension', 'oap', 'pension', 'elderly'],
      minAge: 60,
      maxIncome: 100000,
      lastUpdated: DateTime(2026, 7, 15),
    ),

    SchemeModel(
      id: 'soc_002',
      name: 'Destitute Widow Pension Scheme',
      nameTamil: 'ஆதரவற்ற விதவை உதவித்தொகை திட்டம்',
      description:
          'Monthly financial social security pension of ₹1,200 provided to destitute widows who have lost their husbands and have no independent source of income.',
      descriptionTamil:
          'கணவரை இழந்து வாழ்வாதாரமின்றி தவிக்கும் ஆதரவற்ற விதவைப் பெண்களுக்கு மாதம் ₹1,200 வழங்கும் ஓய்வூதியத் திட்டம்.',
      category: SchemeCategory.socialSecurity,
      department: 'Revenue Department (Social Security Schemes), Tamil Nadu',
      governmentLevel: 'Tamil Nadu',
      eligibility:
          '• Widowed female resident of Tamil Nadu\n• Age 18 years or above\n• Destitute status with annual income below ₹1,00,000\n• Not remarried',
      eligibilityTamil:
          '• தமிழ்நாட்டில் வசிக்கும் 18 வயது நிரம்பிய கணவரை இழந்த பெண்கள்\n• ஆண்டு வருமானம் ₹1 லட்சத்திற்குள் இருக்க வேண்டும்\n• மறுமணம் செய்யாதிருக்க வேண்டும்',
      benefits:
          '• ₹1,200 per month direct bank pension\n• Free rice quota and festival clothing assistance',
      benefitsTamil:
          '• மாதம் ₹1,200 வங்கி கணக்கில் ஓய்வூதியம்\n• இலவச அரிசி மற்றும் பண்டிகை உடைகள்',
      applyLink: 'https://tnesevai.tn.gov.in',
      officialSourceUrl: 'https://tnesevai.tn.gov.in',
      requiredDocuments: [
        'Aadhaar Card of Applicant',
        'Death Certificate of Husband',
        'Destitute Widow Certificate issued by Revenue Divisional Officer (RDO)',
        'Bank Account Passbook',
      ],
      applicationProcess:
          'Apply through the e-Sevai portal or visit the Taluk Office Social Security Section with required revenue certificates.',
      isCentral: false,
      tags: ['social security', 'women', 'widow', 'pension', 'destitute'],
      targetGender: 'female',
      minAge: 18,
      maxIncome: 100000,
      lastUpdated: DateTime(2026, 7, 10),
    ),

    SchemeModel(
      id: 'diff_001',
      name: 'Maintenance Allowance for Differently Abled Persons',
      nameTamil: 'மாற்றுத்திறனாளிகளுக்கான மாதாந்திர பராமரிப்பு உதவித்தொகை',
      description:
          'Monthly financial assistance of ₹2,000 provided to persons with severe physical or intellectual disability having 40% or more disability.',
      descriptionTamil:
          '40% அல்லது அதற்கு மேற்பட்ட ஊனம் உள்ள மாற்றுத்திறனாளிகளுக்கு மாதம் ₹2,000 பராமரிப்பு உதவித்தொகை வழங்கும் திட்டம்.',
      category: SchemeCategory.differentlyAbled,
      department: 'Welfare of Differently Abled Persons Department, Tamil Nadu',
      governmentLevel: 'Tamil Nadu',
      eligibility:
          '• Resident of Tamil Nadu\n• Diagnosed with 40% or more disability (Locomotor, Visual, Hearing, Intellectual, Multiple)\n• Valid UDID / National Disability Identity Card holder',
      eligibilityTamil:
          '• தமிழ்நாட்டில் வசிக்கும் 40% அல்லது அதற்கு மேற்பட்ட மாற்றுத்திறன் கொண்ட நபர்கள்\n• தேசிய மாற்றுத்திறனாளி அடையாள அட்டை (UDID) பெற்றிருக்க வேண்டும்',
      benefits:
          '• ₹2,000 per month maintenance allowance credited directly to bank account\n• Free assistive devices (Wheelchairs, Hearing Aids, Calipers)',
      benefitsTamil:
          '• மாதம் ₹2,000 வங்கிக் கணக்கில் உதவித்தொகை\n• இலவச உபகரணங்கள் மற்றும் மருத்துவ உதவி',
      applyLink: 'https://scd.tn.gov.in',
      officialSourceUrl: 'https://scd.tn.gov.in/schemes',
      requiredDocuments: [
        'Unique Disability ID (UDID) Card',
        'Medical Board Disability Certificate',
        'Aadhaar Card',
        'Bank Account Passbook',
      ],
      applicationProcess:
          'Apply online at scd.tn.gov.in or approach the District Differently Abled Welfare Officer (DDAWO) at District Collectorate.',
      isCentral: false,
      tags: ['differently abled', 'disability', 'pension', 'maintenance allowance', 'scd'],
      forDifferentlyAbled: true,
      lastUpdated: DateTime(2026, 6, 30),
    ),

    SchemeModel(
      id: 'hlt_002',
      name: "Chief Minister's Comprehensive Health Insurance Scheme (CMCHIS)",
      nameTamil: 'முதலமைச்சரின் விரிவான மருத்துவக் காப்பீட்டுத் திட்டம் (CMCHIS)',
      description:
          'Provides cashless hospitalization and surgical treatment cover up to ₹5,00,000 per family per year in accredited government and private hospitals.',
      descriptionTamil:
          'அங்கீகரிக்கப்பட்ட அரசு மற்றும் தனியார் மருத்துவமனைகளில் குடும்பத்திற்கு ஆண்டுக்கு ₹5 லட்சம் வரை கட்டணமில்லா சிகிச்சை அளிக்கும் மருத்துவ காப்பீடு.',
      category: SchemeCategory.health,
      department: 'Health and Family Welfare Department, Government of Tamil Nadu',
      governmentLevel: 'Tamil Nadu',
      eligibility:
          '• Resident family of Tamil Nadu\n• Annual family income below ₹1,20,000 (verified by VAO/Ration card)\n• Enrolled under Smart Ration Card',
      eligibilityTamil:
          '• தமிழ்நாட்டில் வசிக்கும் குடும்பங்கள்\n• குடும்ப ஆண்டு வருமானம் ₹1,20,000-க்கு குறைவாக இருக்க வேண்டும்\n• ஸ்மார்ட் ரேஷன் கார்டு பெற்றிருக்க வேண்டும்',
      benefits:
          '• Up to ₹5,00,000 cashless medical coverage per year\n• Covers 1,513 medical procedures, surgeries, and diagnostic tests\n• Emergency ICU and cardiac care coverage',
      benefitsTamil:
          '• ஆண்டுக்கு ₹5 லட்சம் வரை கட்டணமில்லா உயர் சிகிச்சை\n• 1,513 வகையான சிகிச்சைகள் மற்றும் அறுவை சிகிச்சைகள் உள்ளடக்கம்',
      applyLink: 'https://www.cmchistn.com',
      officialSourceUrl: 'https://www.cmchistn.com/about.php',
      requiredDocuments: [
        'Smart Ration Card (Family Card)',
        'Aadhaar Card of all family members',
        'Income Certificate from VAO (annual income < ₹1.2L)',
      ],
      applicationProcess:
          'Visit the CMCHIS kiosk at the District Collectorate with original Smart Ration Card and Aadhaar cards for biometric card generation.',
      isCentral: false,
      tags: ['health', 'insurance', 'hospital', 'cashless', 'medical', 'cmchis'],
      maxIncome: 120000,
      lastUpdated: DateTime(2026, 7, 22),
    ),

    SchemeModel(
      id: 'hou_001',
      name: 'Kalaignar Kanavu Illam Scheme',
      nameTamil: 'கலைஞர் கனவு இல்லம் திட்டம்',
      description:
          'Flagship rural housing scheme granting ₹3,50,000 to construct durable, climate-resilient concrete houses for hut-dwellers in rural Tamil Nadu.',
      descriptionTamil:
          'கிராமப்புற குடிசைவாழ் ஏழைகளுக்கு தரமான கான்கிரீட் வீடுகள் கட்டித்தர ₹3.5 லட்சம் நிதி வழங்கும் வரலாற்று திட்டம்.',
      category: SchemeCategory.housing,
      department: 'Rural Development and Panchayat Raj Department, Tamil Nadu',
      governmentLevel: 'Tamil Nadu',
      eligibility:
          '• Residing in thatched/thatched-walled huts in rural village panchayats\n• Beneficiary must own rural house site of at least 300 sq. ft.\n• BPL / Low-income family without any other concrete house',
      eligibilityTamil:
          '• கிராமப்புறங்களில் குடிசைகளில் வசிக்கும் ஏழைக் குடும்பங்கள்\n• குறைந்தபட்சம் 300 சதுர அடி சொந்த மனை நிலம் இருக்க வேண்டும்\n• வேறு எங்கும் கான்கிரீட் வீடு இல்லாத குடும்பங்கள்',
      benefits:
          '• ₹3,50,000 grant per house released stage-by-stage as construction progresses\n• Free electricity connection and drinking water facility\n• Toilet assistance from Swachh Bharat Mission included',
      benefitsTamil:
          '• ₹3,50,000 நேரடி வீடு கட்டும் அரசு மானியம்\n• இலவச மின் இணைப்பு மற்றும் குடிநீர் வசதி',
      applyLink: 'https://tnrd.tn.gov.in',
      officialSourceUrl: 'https://tnrd.tn.gov.in/schemes',
      requiredDocuments: [
        'House Site Patta / Title Deed in applicant name',
        'Aadhaar Card and Smart Ration Card',
        'Photograph of existing hut with geotag',
        'Bank Account Passbook',
      ],
      applicationProcess:
          'Apply at the Village Panchayat Office or through the Block Development Officer (BDO - Village Panchayats).',
      isCentral: false,
      tags: ['housing', 'rural home', 'concrete house', 'kalaignar kanavu illam', 'pucca house'],
      maxIncome: 120000,
      lastUpdated: DateTime(2026, 8, 1),
    ),

    SchemeModel(
      id: 'sch_001',
      name: 'Post-Matric Scholarship Scheme for SC/ST/SCC',
      nameTamil: 'ஆதிதிராவிடர் & பழங்குடியினர் போஸ்ட் மெட்ரிக் கல்வி உதவித்தொகை',
      description:
          'Provides 100% compulsory tuition fee waiver, maintenance allowance, and book grants for SC/ST/Scheduled Caste Convert (SCC) students pursuing post-secondary education.',
      descriptionTamil:
          'பள்ளிப் படிப்பை முடித்து கல்லூரி பயிலும் ஆதிதிராவிட மற்றும் பழங்குடியின மாணவர்களுக்கு முழு கல்வி கட்டண விலக்கு மற்றும் பராமரிப்பு உதவித்தொகை.',
      category: SchemeCategory.scholarship,
      department: 'Adi Dravidar and Tribal Welfare Department, Tamil Nadu',
      governmentLevel: 'Tamil Nadu',
      eligibility:
          '• Student belonging to SC, ST, or SCC community\n• Resident of Tamil Nadu\n• Family annual income not exceeding ₹2,50,000\n• Enrolled in recognized college/university in Tamil Nadu',
      eligibilityTamil:
          '• ஆதிதிராவிடர், பழங்குடியினர் வகுப்பைச் சார்ந்த மாணவர்கள்\n• குடும்ப ஆண்டு வருமானம் ₹2.5 லட்சத்திற்குள்\n• அரசு/அரசு உதவிபெறும் அல்லது அங்கீகரிக்கப்பட்ட தனியார் கல்லூரிகளில் படிப்பவர்',
      benefits:
          '• 100% tuition, exam, and non-refundable fees paid directly to institution\n• Monthly maintenance allowance up to ₹1,200 for hostellers / ₹550 for day scholars',
      benefitsTamil:
          '• 100% முழுக் கல்வி கட்டண விலக்கு\n• விடுதி மற்றும் தினசரி பயண பராமரிப்பு உதவித்தொகை',
      applyLink: 'https://tnadtwscholarship.tn.gov.in',
      officialSourceUrl: 'https://adwelfare.tn.gov.in',
      requiredDocuments: [
        'Community Certificate (SC / ST)',
        'Annual Family Income Certificate (< ₹2.5 Lakhs)',
        '10th and 12th Mark sheets',
        'College Admission Confirmation and Fee Slip',
        'Aadhaar linked Student Bank Passbook',
      ],
      applicationProcess:
          'Apply online at tnadtwscholarship.tn.gov.in through the institution nodal officer.',
      isCentral: true,
      tags: ['scholarship', 'sc', 'st', 'post matric', 'college', 'fee waiver', 'higher education'],
      targetCastes: ['SC', 'ST'],
      forStudent: true,
      minAge: 16,
      maxAge: 30,
      maxIncome: 250000,
      lastUpdated: DateTime(2026, 7, 5),
    ),

    SchemeModel(
      id: 'sch_002',
      name: 'BC / MBC / DNC Post-Matric Scholarship',
      nameTamil: 'பிற்படுத்தப்பட்டோர் & மிகவும் பிற்படுத்தப்பட்டோர் கல்வி உதவித்தொகை',
      description:
          'Tuition fee reimbursement, examination fee waiver, and maintenance grant for students belonging to BC, MBC, and Denotified Communities in polytechnics and colleges.',
      descriptionTamil:
          'பிற்படுத்தப்பட்டோர், மிகவும் பிற்படுத்தப்பட்டோர் மற்றும் சீர்மரபினர் மாணவ மாணவியருக்கு கல்லூரி கட்டணம் மற்றும் உதவித்தொகை.',
      category: SchemeCategory.scholarship,
      department: 'BC, MBC and Minorities Welfare Department, Tamil Nadu',
      governmentLevel: 'Tamil Nadu',
      eligibility:
          '• Student belonging to BC, MBC, or DNC community\n• Resident of Tamil Nadu\n• Family annual income up to ₹2,50,000 for 3-year degree courses\n• Enrolled in Government, Aided, or Self-Financing colleges under Govt Quota',
      eligibilityTamil:
          '• BC, MBC, DNC சமூகங்களைச் சார்ந்த கல்லூரி மாணவர்கள்\n• குடும்ப ஆண்டு வருமானம் ₹2.5 லட்சத்திற்குள் இருக்க வேண்டும்',
      benefits:
          '• Tuition fee reimbursement and free exam fees\n• Hostel maintenance charge subsidy for government hostels',
      benefitsTamil:
          '• கல்லூரி கட்டண திருப்பிச் செலுத்துதல்\n• தேர்வுக் கட்டண விலக்கு மற்றும் உணவு மானியம்',
      applyLink: 'https://bcmbcmw.tn.gov.in',
      officialSourceUrl: 'https://bcmbcmw.tn.gov.in/schemes.htm',
      requiredDocuments: [
        'Community Certificate (BC / MBC / DNC)',
        'Income Certificate issued by Revenue Tahsildar',
        'Previous Year Marksheet & Transfer Certificate',
        'Aadhaar Card and Student Bank Passbook',
      ],
      applicationProcess:
          'Submit the scholarship application through the respective College Scholarship Section.',
      isCentral: false,
      tags: ['scholarship', 'bc', 'mbc', 'dnc', 'college', 'student', 'tuition waiver'],
      targetCastes: ['BC', 'MBC', 'DNC'],
      forStudent: true,
      minAge: 16,
      maxAge: 28,
      maxIncome: 250000,
      lastUpdated: DateTime(2026, 7, 8),
    ),
  ];
}

