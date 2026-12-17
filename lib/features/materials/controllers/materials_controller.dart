import 'package:get/get.dart';
import '../../../core/mock_data/mock_database.dart';
import '../../../core/mock_data/mock_models.dart';
import '../../../core/utils/helpers.dart';

class MaterialsController extends GetxController {
  final materialsList = <MaterialModel>[].obs;
  final searchQuery = ''.obs;

  @override
  void onInit() {
    super.onInit();
    materialsList.assignAll(MockDatabase.materials);
  }

  void incrementQuantity(int index) {
    if (materialsList[index].quantityUsed < materialsList[index].stockQuantity) {
      materialsList[index] = materialsList[index].copyWith(
        quantityUsed: materialsList[index].quantityUsed + 1,
      );
    } else {
      Helpers.showWarning('Max available stock reached (${materialsList[index].stockQuantity} ${materialsList[index].unit}).');
    }
  }

  void decrementQuantity(int index) {
    if (materialsList[index].quantityUsed > 0) {
      materialsList[index] = materialsList[index].copyWith(
        quantityUsed: materialsList[index].quantityUsed - 1,
      );
    }
  }

  double get totalMaterialsCost {
    double total = 0.0;
    for (var m in materialsList) {
      total += m.quantityUsed * m.unitPrice;
    }
    return total;
  }

  int get totalItemsUsed {
    int total = 0;
    for (var m in materialsList) {
      total += m.quantityUsed;
    }
    return total;
  }

  void saveMaterialsToJob() {
    Helpers.showSuccess('$totalItemsUsed materials assigned to job. Total: ₹${totalMaterialsCost.toStringAsFixed(0)}');
    if (Get.context != null) {
      Get.back();
    }
  }
}
