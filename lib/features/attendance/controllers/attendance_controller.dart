import 'package:get/get.dart';
import 'package:latlong2/latlong.dart';
import '../../../core/mock_data/mock_database.dart';
import '../../../core/mock_data/mock_models.dart';
import '../../../core/utils/helpers.dart';

class AttendanceController extends GetxController {
  final isPunchedIn = true.obs;
  final punchInTime = '09:12 AM'.obs;
  final punchOutTime = Rxn<String>();
  final workingDuration = '3h 42m 15s'.obs;
  final simulatedLocation = const LatLng(23.1485, 72.5482).obs;
  final locationAddress = 'Adani Shantigram, SG Highway, Ahmedabad'.obs;
  final history = <AttendanceModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    history.assignAll(MockDatabase.attendanceHistory);
  }

  void punchIn() {
    if (isPunchedIn.value) {
      Helpers.showWarning('Already punched in for today!');
      return;
    }

    final now = DateTime.now();
    final timeStr = '${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')} ${now.hour >= 12 ? 'PM' : 'AM'}';
    isPunchedIn.value = true;
    punchInTime.value = timeStr;
    punchOutTime.value = null;

    final newRecord = AttendanceModel(
      id: 'ATT-${DateTime.now().millisecondsSinceEpoch}',
      date: 'Today, 20 Nov',
      punchInTime: timeStr,
      locationName: locationAddress.value,
      punchInLocation: simulatedLocation.value,
      status: 'Present',
      workingHours: 'Active',
    );
    history.insert(0, newRecord);
    Helpers.showSuccess('Punched in successfully at ${locationAddress.value}!');
  }

  void punchOut() {
    if (!isPunchedIn.value) {
      Helpers.showWarning('You must punch in first!');
      return;
    }

    final now = DateTime.now();
    final timeStr = '${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')} ${now.hour >= 12 ? 'PM' : 'AM'}';
    isPunchedIn.value = false;
    punchOutTime.value = timeStr;

    if (history.isNotEmpty) {
      final updated = AttendanceModel(
        id: history.first.id,
        date: history.first.date,
        punchInTime: history.first.punchInTime,
        punchOutTime: timeStr,
        locationName: history.first.locationName,
        punchInLocation: history.first.punchInLocation,
        punchOutLocation: simulatedLocation.value,
        status: 'Present',
        workingHours: workingDuration.value,
      );
      history[0] = updated;
    }
    Helpers.showSuccess('Punched out successfully at $timeStr!');
  }
}
