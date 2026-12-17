import 'dart:async';
import 'package:get/get.dart';
import '../../../core/mock_data/mock_database.dart';
import '../../../core/mock_data/mock_models.dart';
import '../../../core/utils/helpers.dart';

class TimerEntry {
  final String id;
  final String jobTitle;
  final String date;
  final String duration;
  final String notes;

  const TimerEntry({
    required this.id,
    required this.jobTitle,
    required this.date,
    required this.duration,
    required this.notes,
  });
}

class TimerController extends GetxController {
  final isRunning = false.obs;
  final isPaused = false.obs;
  final secondsElapsed = 0.obs;
  final Rxn<JobModel> associatedJob = Rxn<JobModel>();
  final timesheets = <TimerEntry>[].obs;

  Timer? _timer;

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    if (args is JobModel) {
      associatedJob.value = args;
    } else {
      associatedJob.value = MockDatabase.jobs.first;
    }

    // Default timesheet log entries
    timesheets.assignAll([
      const TimerEntry(
        id: 'TIME-01',
        jobTitle: 'Chiller Plant Annual Overhaul',
        date: 'Today, 20 Nov',
        duration: '2h 15m',
        notes: 'Coil cleaning and leak check phase.',
      ),
      const TimerEntry(
        id: 'TIME-02',
        jobTitle: 'Fire Suppression Booster Pump Calibration',
        date: 'Yesterday, 19 Nov',
        duration: '1h 30m',
        notes: 'Diesel engine start-up testing.',
      ),
      const TimerEntry(
        id: 'TIME-03',
        jobTitle: 'Locker Security Battery Replacement',
        date: '17 Nov 2026',
        duration: '1h 15m',
        notes: 'Battery specific gravity testing.',
      ),
    ]);
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }

  void startTimer() {
    if (isRunning.value) return;
    isRunning.value = true;
    isPaused.value = false;
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      secondsElapsed.value++;
    });
  }

  void pauseTimer() {
    if (!isRunning.value || isPaused.value) return;
    _timer?.cancel();
    isPaused.value = true;
  }

  void resumeTimer() {
    if (!isRunning.value || !isPaused.value) return;
    isPaused.value = false;
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      secondsElapsed.value++;
    });
  }

  void stopTimer() {
    _timer?.cancel();
    if (secondsElapsed.value > 0) {
      final duration = Helpers.formatDurationHuman(Duration(seconds: secondsElapsed.value));
      timesheets.insert(
        0,
        TimerEntry(
          id: 'TIME-${DateTime.now().millisecondsSinceEpoch}',
          jobTitle: associatedJob.value?.title ?? 'Field Service Task',
          date: 'Today, 20 Nov',
          duration: duration,
          notes: 'Session saved from live active timer.',
        ),
      );
      Helpers.showSuccess('Timesheet saved: $duration recorded!');
    }
    isRunning.value = false;
    isPaused.value = false;
    secondsElapsed.value = 0;
  }

  String get formattedTime {
    final dur = Duration(seconds: secondsElapsed.value);
    return Helpers.formatDuration(dur);
  }
}
