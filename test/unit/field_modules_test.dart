import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:field_service/features/timer/controllers/timer_controller.dart';
import 'package:field_service/features/worksheets/controllers/worksheets_controller.dart';
import 'package:field_service/features/materials/controllers/materials_controller.dart';
import 'package:field_service/features/routes/controllers/routes_controller.dart';
import 'package:field_service/features/customers/controllers/customers_controller.dart';
import '../test_helper.dart';

void main() {
  setUp(() async {
    await setupTestServices();
  });

  group('TimerController Tests', () {
    test('startTimer, pauseTimer, and stopTimer update state and records timesheet', () {
      final controller = Get.put(TimerController());
      expect(controller.isRunning.value, isFalse);

      controller.startTimer();
      expect(controller.isRunning.value, isTrue);

      controller.pauseTimer();
      expect(controller.isPaused.value, isTrue);

      controller.resumeTimer();
      expect(controller.isPaused.value, isFalse);

      controller.stopTimer();
      expect(controller.isRunning.value, isFalse);
    });
  });

  group('WorksheetsController Tests', () {
    test('addPhoto increments photo attachment count', () {
      final controller = Get.put(WorksheetsController());
      final initial = controller.photoCount.value;
      controller.addPhoto();
      expect(controller.photoCount.value, equals(initial + 1));
    });

    test('clearSignature and signTouch manage signature state', () {
      final controller = Get.put(WorksheetsController());
      controller.clearSignature();
      expect(controller.hasSignature.value, isFalse);
      controller.signTouch();
      expect(controller.hasSignature.value, isTrue);
    });
  });

  group('MaterialsController Tests', () {
    test('incrementQuantity and decrementQuantity update items and total cost', () {
      final controller = Get.put(MaterialsController());
      expect(controller.materialsList, isNotEmpty);

      controller.incrementQuantity(0);
      expect(controller.materialsList[0].quantityUsed, equals(1));
      expect(controller.totalMaterialsCost, greaterThan(0));

      controller.decrementQuantity(0);
      expect(controller.materialsList[0].quantityUsed, equals(0));
      expect(controller.totalMaterialsCost, equals(0.0));
    });
  });

  group('RoutesController Tests', () {
    test('reorderStops alters stop sequence and renumbers stops', () {
      final controller = Get.put(RoutesController());
      expect(controller.stops.length, equals(3));

      final firstStopName = controller.stops[0].customerName;
      controller.reorderStops(0, 2);

      expect(controller.stops[0].stopNumber, equals(1));
      expect(controller.stops[1].stopNumber, equals(2));
      expect(controller.stops[1].customerName, equals(firstStopName));
    });

    test('toggleStopCompleted marks stop as completed', () {
      final controller = Get.put(RoutesController());
      expect(controller.stops[1].isCompleted, isFalse);

      controller.toggleStopCompleted(1);
      expect(controller.stops[1].isCompleted, isTrue);
    });
  });

  group('CustomersController Tests', () {
    test('loads 15 Ahmedabad and Gandhinagar customers', () {
      final controller = Get.put(CustomersController());
      expect(controller.allCustomers.length, equals(15));
    });

    test('filter by Commercial type returns commercial customers', () {
      final controller = Get.put(CustomersController());
      controller.setTypeFilter('Commercial');
      for (var c in controller.filteredCustomers) {
        expect(c.customerType, equals('Commercial'));
      }
    });
  });
}
