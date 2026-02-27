import 'package:flutter/material.dart';

import 'home/shell_home_page.dart';

class MoonlightShellApp extends StatelessWidget {
  const MoonlightShellApp({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: const Color(0xFF0B6B8A),
      brightness: Brightness.light,
    );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Moonlight Shell',
      theme: ThemeData(
        colorScheme: colorScheme,
        scaffoldBackgroundColor: const Color(0xFFF2F7FA),
        appBarTheme: const AppBarTheme(
          centerTitle: false,
          elevation: 0,
          backgroundColor: Colors.transparent,
          foregroundColor: Color(0xFF0C2635),
        ),
        useMaterial3: true,
      ),
      home: const ShellHomePage(),
    );
  }
}
