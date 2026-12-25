import 'package:flutter/foundation.dart';

class _Value<T> extends ChangeNotifier {
  _Value(this._value);

  T _value;

  T get value => _value;

  set value(T newValue) {
    if (_value == newValue) return;
    _value = newValue;
    notifyListeners();
  }

  void refresh() => notifyListeners();
}

class ValueStorage<T> {
  ValueStorage(T value) : _value = _Value<T>(value);

  final _Value<T> _value;

  Map<String, dynamic> changes = <String, dynamic>{};

  void changeValue(String key, dynamic value) {
    changes = {key: value};
    _value.refresh();
  }

  T get value => _value.value;

  set value(T value) {
    _value.value = value;
  }

  VoidCallback addListener(VoidCallback callback) {
    _value.addListener(callback);

    return () => _value.removeListener(callback);
  }
}
