import 'package:get/get.dart';
import '../../../core/mock_data/mock_database.dart';
import '../../../core/mock_data/mock_models.dart';
import '../../../core/utils/helpers.dart';

class RoutesController extends GetxController {
  final stops = <RouteStopModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    stops.assignAll(MockDatabase.todayRoute);
  }

  void reorderStops(int oldIndex, int newIndex) {
    if (newIndex > oldIndex) newIndex -= 1;
    final item = stops.removeAt(oldIndex);
    stops.insert(newIndex, item);

    // Renumber stops
    for (int i = 0; i < stops.length; i++) {
      stops[i] = stops[i].copyWith(stopNumber: i + 1);
    }
    Helpers.showSuccess('Route reordered successfully!');
  }

  void toggleStopCompleted(int index) {
    stops[index] = stops[index].copyWith(
      isCompleted: !stops[index].isCompleted,
    );
    if (stops[index].isCompleted) {
      Helpers.showSuccess('Stop ${index + 1} marked completed!');
    }
  }

  double get totalDistanceKm {
    return stops.fold(0.0, (sum, stop) => sum + stop.distanceKm);
  }

  int get completedStopsCount {
    return stops.where((s) => s.isCompleted).length;
  }
}
