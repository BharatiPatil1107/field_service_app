import 'package:get/get.dart';
import '../../../core/mock_data/mock_database.dart';
import '../../../core/mock_data/mock_models.dart';
import '../../../core/utils/helpers.dart';

class CustomerDetailsController extends GetxController {
  late final Rx<CustomerModel> customer;
  final associatedJobs = <JobModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    if (args is CustomerModel) {
      customer = args.obs;
    } else {
      customer = MockDatabase.customers.first.obs;
    }

    // Find jobs associated with this customer
    final jobs = MockDatabase.jobs.where((j) => j.customerId == customer.value.id).toList();
    associatedJobs.assignAll(jobs);
  }

  void makePhoneCall() {
    Helpers.showSuccess('Initiating call to ${customer.value.phone}...');
  }

  void sendEmail() {
    Helpers.showSuccess('Opening mail client for ${customer.value.email}...');
  }

  void openDirections() {
    Helpers.showSuccess('Launching navigation to ${customer.value.address}...');
  }
}
