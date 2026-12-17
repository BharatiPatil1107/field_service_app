import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/mock_data/mock_database.dart';
import '../../../core/mock_data/mock_models.dart';
import '../../../app/routes/app_routes.dart';

class CustomersController extends GetxController {
  final allCustomers = <CustomerModel>[].obs;
  final filteredCustomers = <CustomerModel>[].obs;
  final searchController = TextEditingController();
  final selectedType = 'All'.obs; // All, Commercial, Industrial, Residential

  @override
  void onInit() {
    super.onInit();
    allCustomers.assignAll(MockDatabase.customers);
    filteredCustomers.assignAll(allCustomers);
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }

  void onSearch(String query) {
    applyFilters(query: query);
  }

  void setTypeFilter(String type) {
    selectedType.value = type;
    applyFilters();
  }

  void applyFilters({String? query}) {
    final q = (query ?? searchController.text).trim().toLowerCase();
    List<CustomerModel> list = List.from(allCustomers);

    if (selectedType.value != 'All') {
      list = list.where((c) => c.customerType.toLowerCase() == selectedType.value.toLowerCase()).toList();
    }

    if (q.isNotEmpty) {
      list = list.where((c) {
        return c.name.toLowerCase().contains(q) ||
            c.companyName.toLowerCase().contains(q) ||
            c.city.toLowerCase().contains(q) ||
            c.phone.contains(q);
      }).toList();
    }

    filteredCustomers.assignAll(list);
  }

  void openCustomerDetails(CustomerModel customer) {
    Get.toNamed(AppRoutes.customerDetails, arguments: customer);
  }
}
