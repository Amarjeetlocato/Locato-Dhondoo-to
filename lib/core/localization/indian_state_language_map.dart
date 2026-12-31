/// Indian State & Union Territory Language Mapping Dataset
///
/// Contains spoken regional languages for all 28 States & 8 Union Territories of India,
/// including GPS coordinate bounding boxes, alternate names, and major city keywords.
class StateLanguageInfo {
  final String stateCode;
  final String stateNameEn;
  final String stateNameHi;
  final String primaryLanguageCode;
  final String primaryLanguageNameEn;
  final String primaryLanguageNameNative;
  final List<String> keywords;
  final double minLat;
  final double maxLat;
  final double minLng;
  final double maxLng;

  const StateLanguageInfo({
    required this.stateCode,
    required this.stateNameEn,
    required this.stateNameHi,
    required this.primaryLanguageCode,
    required this.primaryLanguageNameEn,
    required this.primaryLanguageNameNative,
    required this.keywords,
    required this.minLat,
    required this.maxLat,
    required this.minLng,
    required this.maxLng,
  });

  bool matchesCoordinates(double lat, double lng) {
    return lat >= minLat && lat <= maxLat && lng >= minLng && lng <= maxLng;
  }

  bool matchesKeyword(String input) {
    final clean = input.toLowerCase().trim();
    if (clean.isEmpty) return false;
    for (final kw in keywords) {
      if (clean.contains(kw.toLowerCase())) {
        return true;
      }
    }
    return false;
  }
}

class IndianStateLanguageMap {
  static const List<StateLanguageInfo> allStatesAndUTs = [
    // -------------------------------------------------------------------------
    // 1. TELANGANA (Telugu - te)
    // -------------------------------------------------------------------------
    StateLanguageInfo(
      stateCode: 'TG',
      stateNameEn: 'Telangana',
      stateNameHi: 'तेलंगाना',
      primaryLanguageCode: 'te',
      primaryLanguageNameEn: 'Telugu',
      primaryLanguageNameNative: 'తెలుగు',
      keywords: [
        'telangana',
        'telangna',
        'hyderabad',
        'secunderabad',
        'warangal',
        'nizamabad',
        'karimnagar',
        'khammam',
        'ramagundam',
        'mahbubnagar',
        'nalgonda',
        'adilabad',
        'suryapet',
        'siddipet',
        'rangareddy',
        'medak'
      ],
      minLat: 15.8,
      maxLat: 19.9,
      minLng: 77.2,
      maxLng: 81.8,
    ),

    // -------------------------------------------------------------------------
    // 2. ANDHRA PRADESH (Telugu - te)
    // -------------------------------------------------------------------------
    StateLanguageInfo(
      stateCode: 'AP',
      stateNameEn: 'Andhra Pradesh',
      stateNameHi: 'आंध्र प्रदेश',
      primaryLanguageCode: 'te',
      primaryLanguageNameEn: 'Telugu',
      primaryLanguageNameNative: 'తెలుగు',
      keywords: [
        'andhra',
        'andhra pradesh',
        'visakhapatnam',
        'vizag',
        'vijayawada',
        'guntur',
        'nellore',
        'kurnool',
        'rajahmundry',
        'rajamundry',
        'tirupati',
        'kakinada',
        'kadapa',
        'anantapur',
        'eluru',
        'ongole',
        'chittoor'
      ],
      minLat: 12.6,
      maxLat: 19.2,
      minLng: 76.8,
      maxLng: 84.8,
    ),

    // -------------------------------------------------------------------------
    // 3. TAMIL NADU (Tamil - ta)
    // -------------------------------------------------------------------------
    StateLanguageInfo(
      stateCode: 'TN',
      stateNameEn: 'Tamil Nadu',
      stateNameHi: 'तमिलनाडु',
      primaryLanguageCode: 'ta',
      primaryLanguageNameEn: 'Tamil',
      primaryLanguageNameNative: 'தமிழ்',
      keywords: [
        'tamil',
        'tamil nadu',
        'tamilnadu',
        'chennai',
        'madras',
        'coimbatore',
        'madurai',
        'tiruchirappalli',
        'trichy',
        'salem',
        'tirunelveli',
        'erode',
        'vellore',
        'thanjavur',
        'tuticorin',
        'thoothukudi',
        'dindigul',
        'kanchipuram'
      ],
      minLat: 8.0,
      maxLat: 13.5,
      minLng: 76.2,
      maxLng: 80.3,
    ),

    // -------------------------------------------------------------------------
    // 4. KARNATAKA (Kannada - kn)
    // -------------------------------------------------------------------------
    StateLanguageInfo(
      stateCode: 'KA',
      stateNameEn: 'Karnataka',
      stateNameHi: 'कर्नाटक',
      primaryLanguageCode: 'kn',
      primaryLanguageNameEn: 'Kannada',
      primaryLanguageNameNative: 'ಕನ್ನಡ',
      keywords: [
        'karnataka',
        'bengaluru',
        'bangalore',
        'mysuru',
        'mysore',
        'hubballi',
        'hubli',
        'mangalluru',
        'mangaluru',
        'mangalore',
        'belagavi',
        'belgaum',
        'davangere',
        'ballari',
        'bellary',
        'vijayapura',
        'bijapur',
        'kalaburagi',
        'gulbarga',
        'shimoga',
        'shivamogga',
        'tumakuru',
        'tumkur'
      ],
      minLat: 11.5,
      maxLat: 18.5,
      minLng: 74.0,
      maxLng: 78.5,
    ),

    // -------------------------------------------------------------------------
    // 5. KERALA (Malayalam - ml)
    // -------------------------------------------------------------------------
    StateLanguageInfo(
      stateCode: 'KL',
      stateNameEn: 'Kerala',
      stateNameHi: 'केरला',
      primaryLanguageCode: 'ml',
      primaryLanguageNameEn: 'Malayalam',
      primaryLanguageNameNative: 'മലയാളം',
      keywords: [
        'kerala',
        'thiruvananthapuram',
        'trivandrum',
        'kochi',
        'cochin',
        'ernakulam',
        'kozhikode',
        'calicut',
        'thrissur',
        'trichur',
        'kollam',
        'quilon',
        'alappuzha',
        'alleppey',
        'palakkad',
        'kannur',
        'kottayam',
        'kasaragod'
      ],
      minLat: 8.2,
      maxLat: 12.8,
      minLng: 74.8,
      maxLng: 77.5,
    ),

    // -------------------------------------------------------------------------
    // 6. MAHARASHTRA (Marathi - mr)
    // -------------------------------------------------------------------------
    StateLanguageInfo(
      stateCode: 'MH',
      stateNameEn: 'Maharashtra',
      stateNameHi: 'महाराष्ट्र',
      primaryLanguageCode: 'mr',
      primaryLanguageNameEn: 'Marathi',
      primaryLanguageNameNative: 'मराठी',
      keywords: [
        'maharashtra',
        'mumbai',
        'bombay',
        'pune',
        'poona',
        'nagpur',
        'nashik',
        'nasik',
        'thane',
        'aurangabad',
        'chhatrapati sambhajinagar',
        'solapur',
        'amravati',
        'kolhapur',
        'navi mumbai',
        'pimpri',
        'chinchwad',
        'sangli',
        'jalgaon',
        'akola',
        'latur',
        'dhule',
        'ahmednagar'
      ],
      minLat: 15.6,
      maxLat: 22.0,
      minLng: 72.6,
      maxLng: 80.9,
    ),

    // -------------------------------------------------------------------------
    // 7. GUJARAT (Gujarati - gu)
    // -------------------------------------------------------------------------
    StateLanguageInfo(
      stateCode: 'GJ',
      stateNameEn: 'Gujarat',
      stateNameHi: 'गुजरात',
      primaryLanguageCode: 'gu',
      primaryLanguageNameEn: 'Gujarati',
      primaryLanguageNameNative: 'ગુજરાતી',
      keywords: [
        'gujarat',
        'ahmedabad',
        'ahmadabad',
        'surat',
        'vadodara',
        'baroda',
        'rajkot',
        'bhavnagar',
        'jamnagar',
        'gandhinagar',
        'junagadh',
        'anand',
        'navsari',
        'morbi',
        'nadiad',
        'surendranagar',
        'bharuch',
        'kutch'
      ],
      minLat: 20.1,
      maxLat: 24.7,
      minLng: 68.1,
      maxLng: 74.5,
    ),

    // -------------------------------------------------------------------------
    // 8. WEST BENGAL (Bengali - bn)
    // -------------------------------------------------------------------------
    StateLanguageInfo(
      stateCode: 'WB',
      stateNameEn: 'West Bengal',
      stateNameHi: 'पश्चिम बंगाल',
      primaryLanguageCode: 'bn',
      primaryLanguageNameEn: 'Bengali',
      primaryLanguageNameNative: 'বাংলা',
      keywords: [
        'west bengal',
        'bengal',
        'paschim banga',
        'kolkata',
        'calcutta',
        'howrah',
        'siliguri',
        'asansol',
        'durgapur',
        'bardhaman',
        'burdwan',
        'malda',
        'baharampur',
        'habra',
        'kharagpur',
        'shantipur',
        'dankuni',
        'darjeeling'
      ],
      minLat: 21.5,
      maxLat: 27.2,
      minLng: 85.8,
      maxLng: 89.9,
    ),

    // -------------------------------------------------------------------------
    // 9. ASSAM (Assamese - as)
    // -------------------------------------------------------------------------
    StateLanguageInfo(
      stateCode: 'AS',
      stateNameEn: 'Assam',
      stateNameHi: 'असम',
      primaryLanguageCode: 'as',
      primaryLanguageNameEn: 'Assamese',
      primaryLanguageNameNative: 'অসমীয়া',
      keywords: [
        'assam',
        'asom',
        'guwahati',
        'gauhati',
        'silchar',
        'dibrugarh',
        'jorhat',
        'nagaon',
        'tezpur',
        'tinsukia',
        'bongaigaon',
        'dhubri',
        'karimganj'
      ],
      minLat: 24.1,
      maxLat: 28.0,
      minLng: 89.7,
      maxLng: 96.0,
    ),

    // -------------------------------------------------------------------------
    // 10. ODISHA (Odia - or)
    // -------------------------------------------------------------------------
    StateLanguageInfo(
      stateCode: 'OR',
      stateNameEn: 'Odisha',
      stateNameHi: 'ओडिशा',
      primaryLanguageCode: 'or',
      primaryLanguageNameEn: 'Odia',
      primaryLanguageNameNative: 'ଓଡ଼ିଆ',
      keywords: [
        'odisha',
        'orissa',
        'bhubaneswar',
        'cuttack',
        'rourkela',
        'puri',
        'sambalpur',
        'balasore',
        'baleshwar',
        'berhampur',
        'brahmapur',
        'baripada'
      ],
      minLat: 17.8,
      maxLat: 22.5,
      minLng: 81.4,
      maxLng: 87.5,
    ),

    // -------------------------------------------------------------------------
    // 11. PUNJAB (Punjabi - pa)
    // -------------------------------------------------------------------------
    StateLanguageInfo(
      stateCode: 'PB',
      stateNameEn: 'Punjab',
      stateNameHi: 'पंजाब',
      primaryLanguageCode: 'pa',
      primaryLanguageNameEn: 'Punjabi',
      primaryLanguageNameNative: 'ਪੰਜਾਬੀ',
      keywords: [
        'punjab',
        'ludhiana',
        'amritsar',
        'jalandhar',
        'patiala',
        'bathinda',
        'mohali',
        'sas nagar',
        'pathankot',
        'hoshiarpur',
        'batala',
        'moga'
      ],
      minLat: 29.5,
      maxLat: 32.5,
      minLng: 73.8,
      maxLng: 76.9,
    ),

    // -------------------------------------------------------------------------
    // 12. UTTAR PRADESH (Hindi - hi)
    // -------------------------------------------------------------------------
    StateLanguageInfo(
      stateCode: 'UP',
      stateNameEn: 'Uttar Pradesh',
      stateNameHi: 'उत्तर प्रदेश',
      primaryLanguageCode: 'hi',
      primaryLanguageNameEn: 'Hindi',
      primaryLanguageNameNative: 'हिन्दी',
      keywords: [
        'uttar pradesh',
        'up',
        'lucknow',
        'kanpur',
        'agra',
        'varanasi',
        'banaras',
        'kashi',
        'prayagraj',
        'allahabad',
        'ghaziabad',
        'noida',
        'greater noida',
        'meerut',
        'bareilly',
        'aligarh',
        'moradabad',
        'saharanpur',
        'gorakhpur',
        'firozabad',
        'jhansi',
        'muzaffarnagar',
        'mathura',
        'ayodhya'
      ],
      minLat: 23.8,
      maxLat: 30.4,
      minLng: 77.1,
      maxLng: 84.6,
    ),

    // -------------------------------------------------------------------------
    // 13. MADHYA PRADESH (Hindi - hi)
    // -------------------------------------------------------------------------
    StateLanguageInfo(
      stateCode: 'MP',
      stateNameEn: 'Madhya Pradesh',
      stateNameHi: 'मध्य प्रदेश',
      primaryLanguageCode: 'hi',
      primaryLanguageNameEn: 'Hindi',
      primaryLanguageNameNative: 'हिन्दी',
      keywords: [
        'madhya pradesh',
        'mp',
        'bhopal',
        'indore',
        'gwalior',
        'jabalpur',
        'ujjain',
        'sagar',
        'dewas',
        'satna',
        'ratlam',
        'rewa',
        'murwara',
        'singrauli'
      ],
      minLat: 21.1,
      maxLat: 26.9,
      minLng: 74.0,
      maxLng: 82.8,
    ),

    // -------------------------------------------------------------------------
    // 14. RAJASTHAN (Hindi - hi)
    // -------------------------------------------------------------------------
    StateLanguageInfo(
      stateCode: 'RJ',
      stateNameEn: 'Rajasthan',
      stateNameHi: 'राजस्थान',
      primaryLanguageCode: 'hi',
      primaryLanguageNameEn: 'Hindi',
      primaryLanguageNameNative: 'हिन्दी',
      keywords: [
        'rajasthan',
        'jaipur',
        'jodhpur',
        'udaipur',
        'kota',
        'bikaner',
        'ajmer',
        'bhilwara',
        'alwar',
        'sikar',
        'sri ganganagar',
        'pali',
        'bharatpur'
      ],
      minLat: 23.1,
      maxLat: 30.2,
      minLng: 69.5,
      maxLng: 78.3,
    ),

    // -------------------------------------------------------------------------
    // 15. BIHAR (Hindi - hi)
    // -------------------------------------------------------------------------
    StateLanguageInfo(
      stateCode: 'BR',
      stateNameEn: 'Bihar',
      stateNameHi: 'बिहार',
      primaryLanguageCode: 'hi',
      primaryLanguageNameEn: 'Hindi',
      primaryLanguageNameNative: 'हिन्दी',
      keywords: [
        'bihar',
        'patna',
        'gaya',
        'bhagalpur',
        'muzaffarpur',
        'purnia',
        'darbhanga',
        'bihar sharif',
        'arrah',
        'begusarai',
        'katihar',
        'munger'
      ],
      minLat: 24.3,
      maxLat: 27.5,
      minLng: 83.3,
      maxLng: 88.3,
    ),

    // -------------------------------------------------------------------------
    // 16. HARYANA (Hindi - hi)
    // -------------------------------------------------------------------------
    StateLanguageInfo(
      stateCode: 'HR',
      stateNameEn: 'Haryana',
      stateNameHi: 'हरियाणा',
      primaryLanguageCode: 'hi',
      primaryLanguageNameEn: 'Hindi',
      primaryLanguageNameNative: 'हिन्दी',
      keywords: [
        'haryana',
        'gurugram',
        'gurgaon',
        'faridabad',
        'panipat',
        'ambala',
        'karnal',
        'hisar',
        'rohtak',
        'sonipat',
        'yamunanagar',
        'panchkula',
        'bhiwani'
      ],
      minLat: 27.6,
      maxLat: 30.9,
      minLng: 74.5,
      maxLng: 77.6,
    ),

    // -------------------------------------------------------------------------
    // 17. JHARKHAND (Hindi - hi)
    // -------------------------------------------------------------------------
    StateLanguageInfo(
      stateCode: 'JH',
      stateNameEn: 'Jharkhand',
      stateNameHi: 'झारखंड',
      primaryLanguageCode: 'hi',
      primaryLanguageNameEn: 'Hindi',
      primaryLanguageNameNative: 'हिन्दी',
      keywords: [
        'jharkhand',
        'ranchi',
        'jamshedpur',
        'dhanbad',
        'bokaro',
        'hazaribagh',
        'deoghar',
        'giridih',
        'ramgarh',
        'medininagar',
        'chaisa'
      ],
      minLat: 21.9,
      maxLat: 25.3,
      minLng: 83.3,
      maxLng: 87.9,
    ),

    // -------------------------------------------------------------------------
    // 18. CHHATTISGARH (Hindi - hi)
    // -------------------------------------------------------------------------
    StateLanguageInfo(
      stateCode: 'CG',
      stateNameEn: 'Chhattisgarh',
      stateNameHi: 'छत्तीसगढ़',
      primaryLanguageCode: 'hi',
      primaryLanguageNameEn: 'Hindi',
      primaryLanguageNameNative: 'हिन्दी',
      keywords: [
        'chhattisgarh',
        'raipur',
        'bhilai',
        'bilaspur',
        'korba',
        'durg',
        'rajnandgaon',
        'raigarh',
        'jagdalpur',
        'ambikapur'
      ],
      minLat: 17.8,
      maxLat: 24.1,
      minLng: 80.2,
      maxLng: 84.4,
    ),

    // -------------------------------------------------------------------------
    // 19. UTTARAKHAND (Hindi - hi)
    // -------------------------------------------------------------------------
    StateLanguageInfo(
      stateCode: 'UK',
      stateNameEn: 'Uttarakhand',
      stateNameHi: 'उत्तराखंड',
      primaryLanguageCode: 'hi',
      primaryLanguageNameEn: 'Hindi',
      primaryLanguageNameNative: 'हिन्दी',
      keywords: [
        'uttarakhand',
        'uttaranchal',
        'dehradun',
        'haridwar',
        'roorkee',
        'haldwani',
        'nainital',
        'rishikesh',
        'kashipur',
        'rudrapur'
      ],
      minLat: 28.7,
      maxLat: 31.5,
      minLng: 77.6,
      maxLng: 81.1,
    ),

    // -------------------------------------------------------------------------
    // 20. HIMACHAL PRADESH (Hindi - hi)
    // -------------------------------------------------------------------------
    StateLanguageInfo(
      stateCode: 'HP',
      stateNameEn: 'Himachal Pradesh',
      stateNameHi: 'हिमाचल प्रदेश',
      primaryLanguageCode: 'hi',
      primaryLanguageNameEn: 'Hindi',
      primaryLanguageNameNative: 'हिन्दी',
      keywords: [
        'himachal',
        'himachal pradesh',
        'shimla',
        'dharamshala',
        'mandi',
        'solan',
        'kullu',
        'manali',
        'bilaspur',
        'chamba',
        'una'
      ],
      minLat: 30.4,
      maxLat: 33.2,
      minLng: 75.6,
      maxLng: 79.0,
    ),

    // -------------------------------------------------------------------------
    // 21. DELHI (NCT) (Hindi - hi)
    // -------------------------------------------------------------------------
    StateLanguageInfo(
      stateCode: 'DL',
      stateNameEn: 'Delhi',
      stateNameHi: 'दिल्ली',
      primaryLanguageCode: 'hi',
      primaryLanguageNameEn: 'Hindi',
      primaryLanguageNameNative: 'हिन्दी',
      keywords: [
        'delhi',
        'new delhi',
        'dilli',
        'nct of delhi',
        'connaught place',
        'chandni chowk',
        'dwarka',
        'rohini',
        'saket',
        'lajpat nagar'
      ],
      minLat: 28.4,
      maxLat: 28.9,
      minLng: 76.8,
      maxLng: 77.4,
    ),

    // -------------------------------------------------------------------------
    // 22. GOA (Marathi / English - mr)
    // -------------------------------------------------------------------------
    StateLanguageInfo(
      stateCode: 'GA',
      stateNameEn: 'Goa',
      stateNameHi: 'गोआ',
      primaryLanguageCode: 'mr',
      primaryLanguageNameEn: 'Marathi',
      primaryLanguageNameNative: 'मराठी',
      keywords: [
        'goa',
        'panaji',
        'panjim',
        'margao',
        'vasco da gama',
        'mapusa',
        'ponda'
      ],
      minLat: 14.9,
      maxLat: 15.8,
      minLng: 73.6,
      maxLng: 74.4,
    ),

    // -------------------------------------------------------------------------
    // 23. TRIPURA (Bengali - bn)
    // -------------------------------------------------------------------------
    StateLanguageInfo(
      stateCode: 'TR',
      stateNameEn: 'Tripura',
      stateNameHi: 'त्रिपुरा',
      primaryLanguageCode: 'bn',
      primaryLanguageNameEn: 'Bengali',
      primaryLanguageNameNative: 'বাংলা',
      keywords: [
        'tripura',
        'agartala',
        'udaipur',
        'dharmanagar',
        'kailashahar'
      ],
      minLat: 22.9,
      maxLat: 24.5,
      minLng: 91.1,
      maxLng: 92.4,
    ),

    // -------------------------------------------------------------------------
    // 24. MEGHALAYA (English - en)
    // -------------------------------------------------------------------------
    StateLanguageInfo(
      stateCode: 'ML',
      stateNameEn: 'Meghalaya',
      stateNameHi: 'मेघालय',
      primaryLanguageCode: 'en',
      primaryLanguageNameEn: 'English',
      primaryLanguageNameNative: 'English',
      keywords: ['meghalaya', 'shillong', 'tura', 'jowai', 'nongpoh'],
      minLat: 25.0,
      maxLat: 26.1,
      minLng: 89.8,
      maxLng: 92.8,
    ),

    // -------------------------------------------------------------------------
    // 25. MANIPUR (English - en)
    // -------------------------------------------------------------------------
    StateLanguageInfo(
      stateCode: 'MN',
      stateNameEn: 'Manipur',
      stateNameHi: 'मणिपुर',
      primaryLanguageCode: 'en',
      primaryLanguageNameEn: 'English',
      primaryLanguageNameNative: 'English',
      keywords: ['manipur', 'imphal', 'churachandpur', 'thoubal', 'bishnupur'],
      minLat: 23.8,
      maxLat: 25.7,
      minLng: 93.0,
      maxLng: 94.8,
    ),

    // -------------------------------------------------------------------------
    // 26. NAGALAND (English - en)
    // -------------------------------------------------------------------------
    StateLanguageInfo(
      stateCode: 'NL',
      stateNameEn: 'Nagaland',
      stateNameHi: 'नागालैंड',
      primaryLanguageCode: 'en',
      primaryLanguageNameEn: 'English',
      primaryLanguageNameNative: 'English',
      keywords: ['nagaland', 'kohima', 'dimapur', 'mokokchung', 'tuensang'],
      minLat: 25.2,
      maxLat: 27.1,
      minLng: 93.3,
      maxLng: 95.3,
    ),

    // -------------------------------------------------------------------------
    // 27. MIZORAM (English - en)
    // -------------------------------------------------------------------------
    StateLanguageInfo(
      stateCode: 'MZ',
      stateNameEn: 'Mizoram',
      stateNameHi: 'मिज़ोरम',
      primaryLanguageCode: 'en',
      primaryLanguageNameEn: 'English',
      primaryLanguageNameNative: 'English',
      keywords: ['mizoram', 'aizawl', 'lunglei', 'saiha', 'champhai'],
      minLat: 21.9,
      maxLat: 24.5,
      minLng: 92.2,
      maxLng: 93.4,
    ),

    // -------------------------------------------------------------------------
    // 28. ARUNACHAL PRADESH (English / Hindi - en)
    // -------------------------------------------------------------------------
    StateLanguageInfo(
      stateCode: 'AR',
      stateNameEn: 'Arunachal Pradesh',
      stateNameHi: 'अरुणाचल प्रदेश',
      primaryLanguageCode: 'en',
      primaryLanguageNameEn: 'English',
      primaryLanguageNameNative: 'English',
      keywords: [
        'arunachal',
        'arunachal pradesh',
        'itanagar',
        'naharlagun',
        'pasighat',
        'tawang'
      ],
      minLat: 26.6,
      maxLat: 29.5,
      minLng: 91.5,
      maxLng: 97.4,
    ),

    // -------------------------------------------------------------------------
    // 29. SIKKIM (Hindi - hi)
    // -------------------------------------------------------------------------
    StateLanguageInfo(
      stateCode: 'SK',
      stateNameEn: 'Sikkim',
      stateNameHi: 'सिक्किम',
      primaryLanguageCode: 'hi',
      primaryLanguageNameEn: 'Hindi',
      primaryLanguageNameNative: 'हिन्दी',
      keywords: ['sikkim', 'gangtok', 'namchi', 'pelling', 'mangan'],
      minLat: 27.1,
      maxLat: 28.1,
      minLng: 88.0,
      maxLng: 88.9,
    ),

    // =========================================================================
    // UNION TERRITORIES OF INDIA
    // =========================================================================

    // 30. PUDUCHERRY (Tamil - ta)
    StateLanguageInfo(
      stateCode: 'PY',
      stateNameEn: 'Puducherry',
      stateNameHi: 'पुदुचेरी',
      primaryLanguageCode: 'ta',
      primaryLanguageNameEn: 'Tamil',
      primaryLanguageNameNative: 'தமிழ்',
      keywords: ['puducherry', 'pondicherry', 'karaikal', 'mahe', 'yanam'],
      minLat: 11.8,
      maxLat: 12.0,
      minLng: 79.7,
      maxLng: 79.9,
    ),

    // 31. CHANDIGARH (Punjabi - pa)
    StateLanguageInfo(
      stateCode: 'CH',
      stateNameEn: 'Chandigarh',
      stateNameHi: 'चंडीगढ़',
      primaryLanguageCode: 'pa',
      primaryLanguageNameEn: 'Punjabi',
      primaryLanguageNameNative: 'ਪੰਜਾਬੀ',
      keywords: ['chandigarh'],
      minLat: 30.6,
      maxLat: 30.8,
      minLng: 76.7,
      maxLng: 76.9,
    ),

    // 32. JAMMU & KASHMIR (Urdu / Hindi - ur)
    StateLanguageInfo(
      stateCode: 'JK',
      stateNameEn: 'Jammu and Kashmir',
      stateNameHi: 'जम्मू और कश्मीर',
      primaryLanguageCode: 'ur',
      primaryLanguageNameEn: 'Urdu',
      primaryLanguageNameNative: 'اردو',
      keywords: [
        'jammu',
        'kashmir',
        'srinagar',
        'anantnag',
        'baramulla',
        'udhampur'
      ],
      minLat: 32.2,
      maxLat: 36.0,
      minLng: 73.5,
      maxLng: 78.0,
    ),

    // 33. LADAKH (English / Hindi - en)
    StateLanguageInfo(
      stateCode: 'LA',
      stateNameEn: 'Ladakh',
      stateNameHi: 'लद्दाख',
      primaryLanguageCode: 'en',
      primaryLanguageNameEn: 'English',
      primaryLanguageNameNative: 'English',
      keywords: ['ladakh', 'leh', 'kargil', 'nubra'],
      minLat: 32.5,
      maxLat: 36.0,
      minLng: 75.5,
      maxLng: 80.5,
    ),

    // 34. DAMAN & DIU AND DADRA & NAGAR HAVELI (Gujarati - gu)
    StateLanguageInfo(
      stateCode: 'DN',
      stateNameEn: 'Dadra and Nagar Haveli and Daman and Diu',
      stateNameHi: 'दादरा और नगर हवेली',
      primaryLanguageCode: 'gu',
      primaryLanguageNameEn: 'Gujarati',
      primaryLanguageNameNative: 'ગુજરાતી',
      keywords: ['daman', 'diu', 'silvassa', 'dadra', 'nagar haveli'],
      minLat: 20.0,
      maxLat: 20.5,
      minLng: 72.8,
      maxLng: 73.2,
    ),

    // 35. LAKSHADWEEP (Malayalam - ml)
    StateLanguageInfo(
      stateCode: 'LD',
      stateNameEn: 'Lakshadweep',
      stateNameHi: 'लक्षद्वीप',
      primaryLanguageCode: 'ml',
      primaryLanguageNameEn: 'Malayalam',
      primaryLanguageNameNative: 'മലയാളം',
      keywords: ['lakshadweep', 'kavaratti', 'minicoy', 'agatti'],
      minLat: 8.0,
      maxLat: 12.5,
      minLng: 71.5,
      maxLng: 74.0,
    ),

    // 36. ANDAMAN & NICOBAR ISLANDS (Bengali / Hindi - bn)
    StateLanguageInfo(
      stateCode: 'AN',
      stateNameEn: 'Andaman and Nicobar Islands',
      stateNameHi: 'अंडमान और निकोबार',
      primaryLanguageCode: 'bn',
      primaryLanguageNameEn: 'Bengali',
      primaryLanguageNameNative: 'বাংলা',
      keywords: ['andaman', 'nicobar', 'port blair'],
      minLat: 6.7,
      maxLat: 13.7,
      minLng: 92.2,
      maxLng: 94.0,
    ),
  ];

  /// Detect language code by State/City/Address string lookup
  static String? detectLanguageFromStateName(String name) {
    if (name.trim().isEmpty) return null;
    for (final state in allStatesAndUTs) {
      if (state.matchesKeyword(name)) {
        return state.primaryLanguageCode;
      }
    }
    return null;
  }

  /// Detect language code by GPS Latitude & Longitude coordinates
  static String? detectLanguageFromCoordinates(double lat, double lng) {
    for (final state in allStatesAndUTs) {
      if (state.matchesCoordinates(lat, lng)) {
        return state.primaryLanguageCode;
      }
    }
    return null;
  }

  /// Get complete StateLanguageInfo object by state keyword match
  static StateLanguageInfo? getStateInfo(String nameOrCode) {
    final clean = nameOrCode.toLowerCase().trim();
    if (clean.isEmpty) return null;
    for (final state in allStatesAndUTs) {
      if (state.stateCode.toLowerCase() == clean ||
          state.matchesKeyword(clean)) {
        return state;
      }
    }
    return null;
  }
}
