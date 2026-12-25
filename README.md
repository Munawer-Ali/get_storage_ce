# get_storage_ce

[![pub package](https://img.shields.io/pub/v/get_storage_ce.svg)](https://pub.dev/packages/get_storage_ce)

A maintained fork of [get_storage](https://pub.dev/packages/get_storage) by Jonny Borges. A fast, extra light and synchronous key-value store kept in memory and backed up to disk on every write. Written entirely in Dart.

## Why this fork

- **No GetX dependency.** `get_storage` depends on `get`, and the version it resolves to doesn't compile on current Flutter. `get_storage_ce` only depends on `path_provider` and `web`, and still works great together with GetX.
- **`await box.write()` really waits for the disk.** In `get_storage` the returned future completed before the data was flushed, so killing the app right after a write could lose data.
- **No `MissingPluginException` in tests** when you pass your own path.
- **Wasm support** on web (`package:web`, #176 by @kevmoo).
- Recovers from a corrupted backup file instead of crashing (#175 by @tiiime).

## Switching from get_storage

```yaml
dependencies:
  get_storage_ce: ^2.3.0
```

```dart
import 'package:get_storage_ce/get_storage.dart';
```

The API is the same (`GetStorage`, `ReadWriteValue`, `.val()`).

Supports Android, iOS, Web, Mac, Linux, and fuchsia and Windows**. 
Can store String, int, double, Map and List

### Add to your pubspec:
```
dependencies:
  get_storage_ce:
```
### Install it

You can install packages from the command line:

with `Flutter`:

```css
$  flutter packages get
```

### Import it

Now in your `Dart` code, you can use: 

````dart
import 'package:get_storage_ce/get_storage.dart';
````

### Initialize storage driver with await:
```dart
main() async {
  await GetStorage.init();
  runApp(App());
}
```
#### use GetStorage through an instance or use directly `GetStorage().read('key')`
```dart
final box = GetStorage();
```
#### To write information you must use `write` :
```dart
box.write('quote', 'GetX is the best');
```

#### To read values you use `read`:
```dart
print(box.read('quote'));
// out: GetX is the best

```
#### To remove a key, you can use `remove`:

```dart
box.remove('quote');
```

#### To listen changes you can use `listen`:
```dart
Function? disposeListen;
disposeListen = box.listen((){
  print('box changed');
});
```
#### If you subscribe to events, be sure to dispose them when using:
```dart
disposeListen?.call();
```
#### To listen changes on key you can use `listenKey`:

```dart
box.listenKey('key', (value){
  print('new key is $value');
});
```

#### To erase your container:
```dart
box.erase();
```

#### If you want to create different containers, simply give it a name. You can listen to specific containers, and also delete them.

```dart
GetStorage g = GetStorage('MyStorage');
```

#### To initialize specific container:
```dart
await GetStorage.init('MyStorage');
```

## SharedPreferences Implementation
```dart
class MyPref {
  static final _otherBox = () => GetStorage('MyPref');

  final username = ''.val('username');
  final age = 0.val('age');
  final price = 1000.val('price', getBox: _otherBox);

  // or
  final username2 = ReadWriteValue('username', '');
  final age2 = ReadWriteValue('age', 0);
  final price2 = ReadWriteValue('price', '', _otherBox);
}

...

void updateAge() {
  final age = 0.val('age');
  // or 
  final age = ReadWriteValue('age', 0, () => box);
  // or 
  final age = Get.find<MyPref>().age;

  age.val = 1; // will save to box
  final realAge = age.val; // will read from box
}
```
## When to use GetStorage:
  - simple Maps storage.
  - cache of http requests
  - storage of simple user information.
  - simple and persistent state storage
  - any situation you currently use sharedPreferences.

## When not to use GetStorage:
  - you need indexes.
  -  when you need to always check if the file was written to the storage disk before starting another operation (storage in memory is done instantly and can be read instantly with box.read(), and the backup to disk is done in the background. To make sure the backup is complete, you can use await, but if you need to call await all the time, it makes no sense you are using memory storage).

### You can use this lib even as a modest persistent state manager using Getx SimpleBuilder


## FAQ

**Is get_storage still maintained?**
`get_storage` 2.1.1 is from 2023 and depends on GetX. `get_storage_ce` is a maintained fork with the same API and no GetX dependency.

**get_storage doesn't compile after upgrading Flutter?**
That comes from its `get` dependency. `get_storage_ce` doesn't depend on `get`.

**get_storage loses data when the app is closed?**
In `get_storage`, `await box.write()` returned before the data was written. In `get_storage_ce` it completes after the flush.

**get_storage MissingPluginException in unit tests?**
Pass a path: `GetStorage('box', Directory.systemTemp.path)`. `get_storage_ce` doesn't call `path_provider` when a path is given.

**Where do I report bugs?**
On the [issue tracker](https://github.com/Munawer-Ali/get_storage_ce/issues).
