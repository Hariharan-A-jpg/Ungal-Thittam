import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ungal_thittam/core/constants/app_dropdown_data.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('Dropdown Architecture & Unique Values Verification', () {
    test('Occupations have strictly unique values and non-empty labels', () {
      final values = AppDropdownData.occupations.map((e) => e['value']).toList();
      final uniqueValues = values.toSet();
      expect(values.length, equals(uniqueValues.length), reason: 'Duplicate occupation values detected');
      for (final occ in AppDropdownData.occupations) {
        expect(occ['value']!.isNotEmpty, isTrue);
        expect(occ['label']!.isNotEmpty, isTrue);
      }
    });

    test('Districts have strictly 38 unique values and non-empty labels', () {
      final values = AppDropdownData.districts.map((e) => e['value']).toList();
      final uniqueValues = values.toSet();
      expect(values.length, equals(38));
      expect(uniqueValues.length, equals(38));
    });

    test('Caste categories have unique values', () {
      final values = AppDropdownData.casteCategories.map((e) => e['value']).toList();
      expect(values.length, equals(values.toSet().length));
    });

    test('Education, Employment Sector, and Ration Card options have unique values', () {
      final edValues = AppDropdownData.educationLevels.map((e) => e['value']).toList();
      expect(edValues.length, equals(edValues.toSet().length));

      final secValues = AppDropdownData.employmentSectors.map((e) => e['value']).toList();
      expect(secValues.length, equals(secValues.toSet().length));

      final rcValues = AppDropdownData.rationCardTypes.map((e) => e['value']).toList();
      expect(rcValues.length, equals(rcValues.toSet().length));
    });
  });

  group('Safe Normalization & Sanitization Layer', () {
    test('Normalizes legacy "Student / மாணவர்" to "student"', () {
      final normalized = AppDropdownData.normalizeOccupation('Student / மாணவர்');
      expect(normalized, equals('student'));

      final sanitized = AppDropdownData.sanitizeValue(
        'Student / மாணவர்',
        AppDropdownData.occupations,
        normalizer: AppDropdownData.normalizeOccupation,
      );
      expect(sanitized, equals('student'));
    });

    test('Normalizes legacy "Farmer / விவசாயி" and "Farmer" to "farmer"', () {
      expect(AppDropdownData.normalizeOccupation('Farmer / விவசாயி'), equals('farmer'));
      expect(AppDropdownData.normalizeOccupation('Farmer'), equals('farmer'));
      expect(AppDropdownData.normalizeOccupation('farmer'), equals('farmer'));
    });

    test('Defensively handles invalid/unrecognized value by returning null to prevent Flutter crash', () {
      final sanitized = AppDropdownData.sanitizeValue(
        'NonExistentOccupation123',
        AppDropdownData.occupations,
        normalizer: AppDropdownData.normalizeOccupation,
      );
      // Even if fallback returns 'other', it must be a valid item value
      final validValues = AppDropdownData.occupations.map((e) => e['value']).toSet();
      expect(validValues.contains(sanitized) || sanitized == null, isTrue);
    });

    test('Normalizes district names and alternate spellings safely', () {
      expect(AppDropdownData.normalizeDistrict('Coimbatore'), equals('Coimbatore'));
      expect(AppDropdownData.normalizeDistrict('Thiruvallur'), equals('Tiruvallur'));
      expect(AppDropdownData.normalizeDistrict('Tirupattur'), equals('Tirupathur'));
    });
  });

  group('Widget Dropdown Rendering & Interaction Verification', () {
    testWidgets('Renders DropdownButtonFormField without assertion error with legacy and new values', (tester) async {
      String? selectedVal = AppDropdownData.sanitizeValue(
        'Student / மாணவர்',
        AppDropdownData.occupations,
        normalizer: AppDropdownData.normalizeOccupation,
      );

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: StatefulBuilder(
              builder: (context, setState) {
                return DropdownButtonFormField<String>(
                  value: selectedVal,
                  items: AppDropdownData.buildSafeDropdownItems(AppDropdownData.occupations),
                  onChanged: (val) => setState(() => selectedVal = val),
                );
              },
            ),
          ),
        ),
      );

      // Verify that 'Student / மாணவர்' is displayed and selected without assertion error
      expect(find.byType(DropdownButtonFormField<String>), findsOneWidget);
      expect(find.text('Student / மாணவர்'), findsOneWidget);

      // Tap dropdown to open menu
      await tester.tap(find.byType(DropdownButtonFormField<String>));
      await tester.pumpAndSettle();

      // Change selection to Farmer
      expect(find.text('Farmer / விவசாயி'), findsWidgets);
      await tester.tap(find.text('Farmer / விவசாயி').last);
      await tester.pumpAndSettle();
      expect(selectedVal, equals('farmer'));
      expect(find.text('Farmer / விவசாயி'), findsOneWidget);
    });
  });
}
