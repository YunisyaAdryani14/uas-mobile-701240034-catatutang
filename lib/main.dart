import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/catatan_provider.dart';
import 'screens/beranda_screen.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => CatatanProvider()..muatData(),
      child: const CatatUtangApp(),
    ),
  );
}

class CatatUtangApp extends StatelessWidget {
  const CatatUtangApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CatatUtang',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.teal,
      ),
      home: const BerandaScreen(),
    );
  }
}