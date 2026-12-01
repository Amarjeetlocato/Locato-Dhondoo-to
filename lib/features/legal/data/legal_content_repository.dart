import 'package:locato/features/legal/domain/legal_section.dart';
import 'package:locato/features/legal/data/terms_en_hi_bn_mr.dart';
import 'package:locato/features/legal/data/terms_ta_te_kn_ml.dart';
import 'package:locato/features/legal/data/terms_gu_pa_or_as_ur.dart';
import 'package:locato/features/legal/data/privacy_en_hi_bn_mr.dart';
import 'package:locato/features/legal/data/privacy_ta_te_kn_ml.dart';
import 'package:locato/features/legal/data/privacy_gu_pa_or_as_ur.dart';

class LegalContentRepository {
  static final Map<String, List<LegalSection>> _allTerms = {
    ...termsContentPart1,
    ...termsContentPart2,
    ...termsContentPart3,
  };

  static final Map<String, List<LegalSection>> _allPrivacy = {
    ...privacyContentPart1,
    ...privacyContentPart2,
    ...privacyContentPart3,
  };

  static List<LegalSection> getTermsSections(String languageCode) {
    return _allTerms[languageCode] ?? _allTerms['en']!;
  }

  static List<LegalSection> getPrivacySections(String languageCode) {
    return _allPrivacy[languageCode] ?? _allPrivacy['en']!;
  }

  static const List<Map<String, String>> supportedLanguages = [
    {'code': 'en', 'native': 'English'},
    {'code': 'hi', 'native': 'हिन्दी (Hindi)'},
    {'code': 'bn', 'native': 'বাংলা (Bengali)'},
    {'code': 'mr', 'native': 'मराठी (Marathi)'},
    {'code': 'ta', 'native': 'தமிழ் (Tamil)'},
    {'code': 'te', 'native': 'తెలుగు (Telugu)'},
    {'code': 'kn', 'native': 'ಕನ್ನಡ (Kannada)'},
    {'code': 'ml', 'native': 'മലയാളം (Malayalam)'},
    {'code': 'gu', 'native': 'ગુજરાતી (Gujarati)'},
    {'code': 'pa', 'native': 'ਪੰਜਾਬੀ (Punjabi)'},
    {'code': 'or', 'native': 'ଓଡ଼ିଆ (Odia)'},
    {'code': 'as', 'native': 'অসমীয়া (Assamese)'},
    {'code': 'ur', 'native': 'اردو (Urdu)'},
  ];
}
