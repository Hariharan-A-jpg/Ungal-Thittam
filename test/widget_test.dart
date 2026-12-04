import 'package:flutter_test/flutter_test.dart';
import 'package:ungal_thittam/models/scheme_model.dart';
import 'package:ungal_thittam/services/government_api_service.dart';
import 'package:ungal_thittam/services/scheme_vector_store_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('Scheme Data Freshness & RAG Tests', () {
    test('SchemeModel correctly computes expiry and freshness status', () {
      final freshScheme = SchemeModel(
        id: 'test_1',
        name: 'Fresh Scheme',
        nameTamil: 'புதிய திட்டம்',
        description: 'Description',
        descriptionTamil: 'விளக்கம்',
        category: SchemeCategory.education,
        eligibility: 'All students',
        eligibilityTamil: 'அனைத்து மாணவர்கள்',
        benefits: 'Scholarship',
        benefitsTamil: 'உதவித்தொகை',
        applyLink: 'https://www.tn.gov.in',
        isCentral: false,
        tags: ['education'],
        lastUpdated: DateTime.now(),
        expiryDate: DateTime.now().add(const Duration(days: 30)),
      );

      final expiredScheme = SchemeModel(
        id: 'test_2',
        name: 'Expired Scheme',
        nameTamil: 'காலாவதியான திட்டம்',
        description: 'Description',
        descriptionTamil: 'விளக்கம்',
        category: SchemeCategory.education,
        eligibility: 'All students',
        eligibilityTamil: 'அனைத்து மாணவர்கள்',
        benefits: 'Scholarship',
        benefitsTamil: 'உதவித்தொகை',
        applyLink: 'https://www.tn.gov.in',
        isCentral: false,
        tags: ['education'],
        lastUpdated: DateTime.now().subtract(const Duration(days: 100)),
        expiryDate: DateTime.now().subtract(const Duration(days: 5)),
      );

      expect(freshScheme.isExpired, isFalse);
      expect(freshScheme.isOutdated, isFalse);
      expect(expiredScheme.isExpired, isTrue);
      expect(expiredScheme.isOutdated, isTrue);
    });

    test('SchemeVectorStoreService performs similarity search and RAG indexing', () {
      final vectorStore = SchemeVectorStoreService();
      final testSchemes = [
        SchemeModel(
          id: 'rag_01',
          name: 'Chief Minister Breakfast Scheme',
          nameTamil: 'காலை உணவு திட்டம்',
          description: 'Free breakfast for primary students',
          descriptionTamil: 'காலை உணவு',
          category: SchemeCategory.education,
          eligibility: 'Primary school students',
          eligibilityTamil: 'பள்ளி மாணவர்கள்',
          benefits: 'Hot meals',
          benefitsTamil: 'உணவு',
          applyLink: 'https://tn.gov.in',
          isCentral: false,
          tags: ['breakfast', 'school'],
          lastUpdated: DateTime.now(),
        ),
      ];

      vectorStore.indexSchemes(testSchemes);
      expect(vectorStore.isIndexed, isTrue);
      expect(vectorStore.documentCount, equals(1));

      final results = vectorStore.similaritySearch('breakfast school');
      expect(results.length, equals(1));
      expect(results.first.id, equals('rag_01'));
    });

    test('GovernmentApiService fetches live simulated scheme data', () async {
      final apiService = GovernmentApiService();
      final schemes = await apiService.fetchLatestSchemes();
      expect(schemes.isNotEmpty, isTrue);
      expect(schemes.first.dataOrigin, equals('tn_gov_api'));
    });
  });
}
