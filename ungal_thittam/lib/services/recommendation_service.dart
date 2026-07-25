import '../models/scheme_model.dart';
import '../models/user_profile_model.dart';
import 'ai_engine.dart';

class RecommendationService {
  final AIEngine _ai = AIEngine();

  List<SchemeModel> getRecommendedSchemes(UserProfileModel profile) {
    return _ai
        .getRecommendations(profile)
        .map((r) => r.scheme)
        .toList();
  }

  List<SchemeModel> getSchemesByCategory(SchemeCategory category) {
    return _ai
        .querySchemes(category.displayName, null)
        .map((r) => r.scheme)
        .where((s) => s.category == category && !s.isExpired)
        .toList();
  }

  List<SchemeModel> searchSchemes(String query) {
    return _ai
        .querySchemes(query, null)
        .map((r) => r.scheme)
        .toList();
  }
}
