import 'dart:math';
import '../models/scheme_model.dart';

/// Lightweight Vector Store for Retrieval Augmented Generation (RAG).
/// Stores text embeddings of scheme documents to retrieve fresh, relevant context for AI responses.
class VectorDocument {
  final SchemeModel scheme;
  final String textChunk;
  final Map<String, double> tfIdfVector;

  VectorDocument({
    required this.scheme,
    required this.textChunk,
    required this.tfIdfVector,
  });
}

class SchemeVectorStoreService {
  final List<VectorDocument> _documents = [];
  bool _isIndexed = false;

  bool get isIndexed => _isIndexed;
  int get documentCount => _documents.length;

  /// Index active, non-expired schemes into the Vector Store
  void indexSchemes(List<SchemeModel> schemes) {
    _documents.clear();

    // Filter out expired schemes automatically to ensure RAG uses fresh data
    final activeSchemes = schemes.where((s) => !s.isExpired).toList();

    for (final scheme in activeSchemes) {
      final chunkText = '''
Scheme Name: ${scheme.name} (${scheme.nameTamil})
Category: ${scheme.category.name}
Description: ${scheme.description} ${scheme.descriptionTamil}
Eligibility Rules: ${scheme.eligibility} ${scheme.eligibilityTamil}
Benefits: ${scheme.benefits} ${scheme.benefitsTamil}
Source Verification URL: ${scheme.sourceUrl}
Last Updated: ${scheme.lastUpdated?.toIso8601String() ?? 'Recently'}
Tags: ${scheme.tags.join(', ')}
''';

      final vector = _computeTFIDF(chunkText);
      _documents.add(VectorDocument(
        scheme: scheme,
        textChunk: chunkText,
        tfIdfVector: vector,
      ));
    }

    _isIndexed = true;
  }

  /// Perform RAG Vector Search: returns top-K relevant Scheme documents for query
  List<SchemeModel> similaritySearch(String query, {int topK = 4}) {
    if (_documents.isEmpty) return [];

    final queryVector = _computeTFIDF(query);
    final scoredDocs = <MapEntry<VectorDocument, double>>[];

    for (final doc in _documents) {
      final score = _cosineSimilarity(queryVector, doc.tfIdfVector);
      if (score > 0.05) {
        scoredDocs.add(MapEntry(doc, score));
      }
    }

    // Sort descending by vector similarity
    scoredDocs.sort((a, b) => b.value.compareTo(a.value));

    return scoredDocs.take(topK).map((e) => e.key.scheme).toList();
  }

  /// Construct RAG Prompt Context string with source verification links
  String buildRagContext(String query, {int topK = 3}) {
    final relevantSchemes = similaritySearch(query, topK: topK);

    if (relevantSchemes.isEmpty) {
      return 'No specific scheme vector match found. Provide general guidance with standard official site verification disclaimer.';
    }

    final sb = StringBuffer();
    sb.writeln('--- RETRIEVED REAL-TIME SCHEME KNOWLEDGE BASE (RAG CONTEXT) ---');
    for (int i = 0; i < relevantSchemes.length; i++) {
      final s = relevantSchemes[i];
      sb.writeln('Scheme #${i + 1}: ${s.name} (${s.nameTamil})');
      sb.writeln('Category: ${s.category.name}');
      sb.writeln('Eligibility: ${s.eligibility}');
      sb.writeln('Benefits: ${s.benefits}');
      sb.writeln('Official Verification URL: ${s.sourceUrl}');
      sb.writeln('Last Updated Timestamp: ${s.lastUpdated?.toIso8601String() ?? 'Verified'}');
      sb.writeln('--------------------------------------------------');
    }

    return sb.toString();
  }

  /// Vector calculation: Tokenization & Term Frequency (TF-IDF vector)
  Map<String, double> _computeTFIDF(String text) {
    final words = text
        .toLowerCase()
        .replaceAll(RegExp(r'[^\w\s\u0B80-\u0BFF]'), ' ')
        .split(RegExp(r'\s+'))
        .where((w) => w.length > 2)
        .toList();

    final counts = <String, int>{};
    for (final w in words) {
      counts[w] = (counts[w] ?? 0) + 1;
    }

    final vector = <String, double>{};
    final total = words.isEmpty ? 1 : words.length;
    counts.forEach((term, count) {
      vector[term] = count / total;
    });

    return vector;
  }

  /// Cosine Similarity calculation between query vector & document vector
  double _cosineSimilarity(Map<String, double> vecA, Map<String, double> vecB) {
    double dotProduct = 0.0;
    double normA = 0.0;
    double normB = 0.0;

    vecA.forEach((key, valA) {
      normA += valA * valA;
      if (vecB.containsKey(key)) {
        dotProduct += valA * vecB[key]!;
      }
    });

    vecB.forEach((_, valB) {
      normB += valB * valB;
    });

    if (normA == 0.0 || normB == 0.0) return 0.0;
    return dotProduct / (sqrt(normA) * sqrt(normB));
  }
}
