import 'package:flutter/material.dart';
import 'package:get_storage_ce/get_storage.dart';

Future<void> main() async {
  await GetStorage.init();
  runApp(const App());
}

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  final box = GetStorage();
  late final VoidCallback _stopListening;

  bool get isDark => box.read<bool>('darkmode') ?? false;

  @override
  void initState() {
    super.initState();
    _stopListening = box.listenKey('darkmode', (_) => setState(() {}));
  }

  @override
  void dispose() {
    _stopListening();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: isDark ? ThemeData.dark() : ThemeData.light(),
      home: Scaffold(
        appBar: AppBar(title: const Text('Get Storage')),
        body: Center(
          child: SwitchListTile(
            value: isDark,
            title: const Text('Touch to change ThemeMode'),
            onChanged: (value) => box.write('darkmode', value),
          ),
        ),
      ),
    );
  }
}
