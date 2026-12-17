import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/mock_data/mock_database.dart';
import '../../../core/mock_data/mock_models.dart';
import '../../../core/utils/helpers.dart';

class ProfileController extends GetxController {
  final technician = MockDatabase.technicians.first.obs;
  
  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final emailController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    final tech = technician.value;
    nameController.text = tech.name;
    phoneController.text = tech.phone;
    emailController.text = tech.email;
  }

  @override
  void onClose() {
    nameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    super.onClose();
  }

  void updateProfile() {
    technician.value = TechnicianModel(
      id: technician.value.id,
      name: nameController.text.trim(),
      email: emailController.text.trim(),
      phone: phoneController.text.trim(),
      role: technician.value.role,
      designation: technician.value.designation,
      department: technician.value.department,
      location: technician.value.location,
      isAvailable: technician.value.isAvailable,
      rating: technician.value.rating,
      completedJobs: technician.value.completedJobs,
    );
    Helpers.showSuccess('Technician profile updated successfully!');
  }
}
