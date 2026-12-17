import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:field_service/app/app.dart';
import 'package:field_service/core/constants/app_constants.dart';
import '../test_helper.dart';

void main() {
  setUp(() async {
    await setupTestServices();
  });

  group('App Initialization Widget Tests', () {
    testWidgets('App renders splash screen initially with app name and icon', (WidgetTester tester) async {
      await tester.pumpWidget(const FieldServiceApp());

      // Splash screen should show the app name
      expect(find.text(AppConstants.appName), findsOneWidget);
      expect(find.text(AppConstants.appTagline), findsOneWidget);
      expect(find.byIcon(Icons.engineering), findsOneWidget);

      // Fast-forward past the splash timer and animations to complete navigation
      await tester.pump(const Duration(seconds: 3));
      await tester.pumpAndSettle();
    });
  });
}
