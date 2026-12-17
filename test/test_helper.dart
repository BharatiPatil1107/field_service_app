import 'dart:io';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:field_service/core/services/storage_service.dart';
import 'package:field_service/core/services/theme_service.dart';

Future<void> initTestStorage() async {
  TestWidgetsFlutterBinding.ensureInitialized();
  
  // Set up unique mock path provider per test run
  final tempDir = Directory.systemTemp.createTempSync('fs_test_');
  const channel = MethodChannel('plugins.flutter.io/path_provider');
  TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
      .setMockMethodCallHandler(channel, (MethodCall methodCall) async {
    return tempDir.path;
  });

  await GetStorage.init();
}

Future<void> setupTestServices() async {
  Get.testMode = true;
  Get.reset();
  Get.testMode = true;
  await initTestStorage();
  await GetStorage().erase();
  Get.put(StorageService(), permanent: true);
  Get.put(ThemeService(), permanent: true);
}
