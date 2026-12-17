import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class StorageService extends GetxService {
  late final GetStorage _box;

  static StorageService get to => Get.find<StorageService>();

  @override
  void onInit() {
    super.onInit();
    _box = GetStorage();
  }

  // Generic read/write
  T? read<T>(String key) => _box.read<T>(key);

  Future<void> write(String key, dynamic value) => _box.write(key, value);

  Future<void> remove(String key) => _box.remove(key);

  bool hasKey(String key) => _box.hasData(key);

  Future<void> clearAll() => _box.erase();
}
