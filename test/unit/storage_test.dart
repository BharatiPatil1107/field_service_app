import 'package:flutter_test/flutter_test.dart';
import 'package:field_service/core/services/storage_service.dart';
import '../test_helper.dart';

void main() {
  setUp(() async {
    await setupTestServices();
  });

  group('StorageService Tests', () {
    test('write and read data correctly', () async {
      final storage = StorageService.to;
      await storage.write('test_key', 'test_value');

      expect(storage.read<String>('test_key'), equals('test_value'));
    });

    test('hasKey returns true when key exists and false otherwise', () async {
      final storage = StorageService.to;
      await storage.write('exists_key', 12345);

      expect(storage.hasKey('exists_key'), isTrue);
      expect(storage.hasKey('non_existent_key'), isFalse);
    });

    test('remove deletes the specified key', () async {
      final storage = StorageService.to;
      await storage.write('delete_key', true);
      expect(storage.hasKey('delete_key'), isTrue);

      await storage.remove('delete_key');
      expect(storage.hasKey('delete_key'), isFalse);
    });

    test('clearAll removes all keys from storage', () async {
      final storage = StorageService.to;
      await storage.write('key1', 'val1');
      await storage.write('key2', 'val2');

      await storage.clearAll();
      expect(storage.read('key1'), isNull);
      expect(storage.read('key2'), isNull);
    });
  });
}
