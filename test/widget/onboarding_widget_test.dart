import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:field_service/app/routes/app_pages.dart';
import 'package:field_service/app/routes/app_routes.dart';
import 'package:field_service/core/constants/app_constants.dart';
import 'package:field_service/core/services/storage_service.dart';
import 'package:field_service/features/authentication/controllers/onboarding_controller.dart';
import '../test_helper.dart';

void main() {
  setUp(() async {
    await setupTestServices();
    Get.put(OnboardingController());
  });

  group('OnboardingScreen Widget Tests', () {
    testWidgets('renders initial slide and Skip button', (WidgetTester tester) async {
      await tester.pumpWidget(
        GetMaterialApp(
          initialRoute: AppRoutes.onboarding,
          getPages: AppPages.routes,
        ),
      );

      expect(find.text('Skip'), findsOneWidget);
      expect(find.text('Smart Field Operations'), findsOneWidget);
      expect(find.text('Continue'), findsOneWidget);
    });

    testWidgets('tapping Skip finishes onboarding and records in storage', (WidgetTester tester) async {
      await tester.pumpWidget(
        GetMaterialApp(
          initialRoute: AppRoutes.onboarding,
          getPages: AppPages.routes,
        ),
      );

      await tester.tap(find.text('Skip'));
      await tester.pumpAndSettle();

      final storage = Get.find<StorageService>();
      expect(storage.read<bool>(AppConstants.storageKeyOnboardingDone), isTrue);
    });

    testWidgets('tapping Continue advances slide', (WidgetTester tester) async {
      await tester.pumpWidget(
        GetMaterialApp(
          initialRoute: AppRoutes.onboarding,
          getPages: AppPages.routes,
        ),
      );

      await tester.tap(find.text('Continue'));
      await tester.pumpAndSettle();

      final controller = Get.find<OnboardingController>();
      expect(controller.currentPage.value, equals(1));
      expect(find.text('Optimized Route Navigation'), findsOneWidget);
    });
  });
}
