import '../models/scheme_model.dart';

class SchemesData {
  static const List<SchemeModel> allSchemes = [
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
  ];
}
