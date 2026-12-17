import 'package:get/get.dart';
import '../../../core/mock_data/mock_database.dart';
import '../../../core/mock_data/mock_models.dart';
import '../../../core/utils/helpers.dart';

class TeamController extends GetxController {
  final technicians = <TechnicianModel>[].obs;
  final selectedDepartment = 'All'.obs;

  final departments = ['All', 'HVAC & Electrical', 'Solar & Power Backup', 'Hydraulics & Pumps', 'High Voltage Systems'];

  @override
  void onInit() {
    super.onInit();
    technicians.assignAll(MockDatabase.technicians);
  }

  void setDepartment(String dept) {
    selectedDepartment.value = dept;
  }

  List<TechnicianModel> get filteredTechnicians {
    if (selectedDepartment.value == 'All') {
      return technicians;
    }
    return technicians.where((t) => t.department == selectedDepartment.value).toList();
  }

  void dispatchJob(TechnicianModel technician) {
    Helpers.showSuccess('Job dispatched to ${technician.name} (${technician.designation})!');
  }
}
