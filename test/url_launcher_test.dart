import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ungal_thittam/models/scheme_model.dart';
import 'package:ungal_thittam/data/schemes_data.dart';
import 'package:ungal_thittam/services/url_launcher_helper.dart';

void main() {
  group('SchemeModel URL & Portal Requirements', () {
    test('Each scheme has a valid official government URL', () {
      final schemes = SchemesData.allSchemes;
      expect(schemes.isNotEmpty, isTrue);

      for (final scheme in schemes) {
        expect(scheme.applyLink.isNotEmpty, isTrue,
            reason: 'Scheme ${scheme.id} must have a non-empty applyLink');
        expect(scheme.applyUrl, equals(scheme.applyLink),
            reason: 'applyUrl alias must match applyLink');

        final uri = Uri.tryParse(scheme.applyUrl);
        expect(uri, isNotNull,
            reason: 'Scheme ${scheme.id} URL must be parseable');
        expect(uri!.scheme, anyOf('http', 'https'),
            reason: 'Scheme ${scheme.id} must use HTTP/HTTPS');
        expect(uri.host.isNotEmpty, isTrue,
            reason: 'Scheme ${scheme.id} must have a valid host');

        // Verify no fake dummy example.com URLs are used
        expect(uri.host.contains('example.com'), isFalse,
            reason: 'Scheme ${scheme.id} must not use example.com');
      }
    });

    test('Scholarships specifically have authentic scholarship portal URLs', () {
      final scholarships = SchemesData.allSchemes
          .where((s) => s.category == SchemeCategory.scholarship)
          .toList();

      expect(scholarships.isNotEmpty, isTrue);

      for (final s in scholarships) {
        expect(s.applyUrl.startsWith('https://'), isTrue,
            reason: 'Scholarship ${s.name} must use HTTPS');
        expect(
          s.applyUrl.contains('gov.in') || s.applyUrl.contains('.in'),
          isTrue,
          reason: 'Scholarship ${s.name} should direct to official portal',
        );
      }
    });
  });

  group('openOfficialPortal URL Validation Tests', () {
    testWidgets('Rejects invalid or malformed URLs and shows SnackBar',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Builder(
              builder: (context) => ElevatedButton(
                onPressed: () => openOfficialPortal(context, 'invalid_url'),
                child: const Text('Test Invalid URL'),
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Test Invalid URL'));
      await tester.pumpAndSettle();

      expect(find.byType(SnackBar), findsOneWidget);
      expect(find.text('Invalid application URL'), findsOneWidget);
    });

    testWidgets('Rejects empty URLs gracefully with SnackBar',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Builder(
              builder: (context) => ElevatedButton(
                onPressed: () => openOfficialPortal(context, '   '),
                child: const Text('Test Empty URL'),
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Test Empty URL'));
      await tester.pumpAndSettle();

      expect(find.byType(SnackBar), findsOneWidget);
      expect(find.text('Application URL is not available'), findsOneWidget);
    });

    testWidgets('Rejects non-HTTP schemes like ftp:// or mailto:',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Builder(
              builder: (context) => ElevatedButton(
                onPressed: () =>
                    openOfficialPortal(context, 'ftp://files.gov.in/app.pdf'),
                child: const Text('Test FTP URL'),
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Test FTP URL'));
      await tester.pumpAndSettle();

      expect(find.byType(SnackBar), findsOneWidget);
      expect(find.text('Invalid application URL'), findsOneWidget);
    });

    testWidgets('Shows Tamil SnackBar when isTamil is true for invalid URL',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Builder(
              builder: (context) => ElevatedButton(
                onPressed: () => openOfficialPortal(
                  context,
                  'not_a_url',
                  isTamil: true,
                ),
                child: const Text('Test Tamil Invalid URL'),
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Test Tamil Invalid URL'));
      await tester.pumpAndSettle();

      expect(find.byType(SnackBar), findsOneWidget);
      expect(find.text('தவறான இணையதள முகவரி'), findsOneWidget);
    });
  });
}
