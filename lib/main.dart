import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/hymn_provider.dart';
import 'ui/screens/main_shell.dart';

void main() {
  runApp(const DeftereGimmeApp());
}

class DeftereGimmeApp extends StatelessWidget {
  const DeftereGimmeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => HymnProvider()..loadHymns(),
      child: MaterialApp(
        title: 'Deftere Gimɗi',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1B4D3E)),
          useMaterial3: true,
        ),
        home: const MainShell(),
      ),
    );
  }
}
