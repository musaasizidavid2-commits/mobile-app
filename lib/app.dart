import 'package:flutter/material.dart';
import 'screens/main_shell.dart';
import 'state/store_controller.dart';
import 'theme/app_theme.dart';

class KovaStoreApp extends StatefulWidget {
  const KovaStoreApp({super.key});

  @override
  State<KovaStoreApp> createState() => _KovaStoreAppState();
}

class _KovaStoreAppState extends State<KovaStoreApp> {
  final StoreController _controller = StoreController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return StoreScope(
      controller: _controller,
      child: MaterialApp(
        title: 'KOVA Store',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        home: const MainShell(),
      ),
    );
  }
}
