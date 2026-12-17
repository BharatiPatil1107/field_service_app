import 'package:get/get.dart';
import '../controllers/customers_controller.dart';
import '../controllers/customer_details_controller.dart';

class CustomersBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CustomersController>(() => CustomersController());
    Get.lazyPut<CustomerDetailsController>(() => CustomerDetailsController());
  }
}
