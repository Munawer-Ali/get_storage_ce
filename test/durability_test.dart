import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:get_storage_ce/get_storage.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory dir;

  setUp(() => dir = Directory.systemTemp.createTempSync('gs_test'));
  tearDown(() => dir.deleteSync(recursive: true));

  test('await write() means the data is on disk', () async {
    final box = GetStorage('durable', dir.path);
    await box.initStorage;
    await box.write('token', 'abc');
    final file = File('${dir.path}/durable.gs');
    final saved = json.decode(file.readAsStringSync()) as Map;
    expect(saved['token'], 'abc');
  });

  test('several writes in one go are all saved', () async {
    final box = GetStorage('batch', dir.path);
    await box.initStorage;
    await Future.wait([
      box.write('a', 1),
      box.write('b', 2),
      box.write('c', 3),
    ]);
    final saved =
        json.decode(File('${dir.path}/batch.gs').readAsStringSync()) as Map;
    expect(saved, {'a': 1, 'b': 2, 'c': 3});
  });

  test('listeners are notified on write', () async {
    final box = GetStorage('listen', dir.path);
    await box.initStorage;
    final seen = <dynamic>[];
    final dispose = box.listenKey('k', seen.add);
    await box.write('k', 'v1');
    await box.write('k', 'v2');
    dispose();
    expect(seen, ['v1', 'v2']);
  });
}
