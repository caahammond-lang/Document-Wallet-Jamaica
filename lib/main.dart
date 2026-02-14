import 'package:flutter/material.dart';
import 'package:jamaican_motorist_vault/screens/digital_vault_screen.dart';
import 'package:jamaican_motorist_vault/theme/app_theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Jamaican Motorist Vault',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: const DigitalVaultScreen(),
    );
  }
}
