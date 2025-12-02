import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'viewmodels/analise_viewmodel.dart';
import 'viewmodels/login_viewmodel.dart';
import 'viewmodels/cadastro_viewmodel.dart';
import 'views/tela_login.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => LoginViewModel()),
        ChangeNotifierProvider(create: (_) => AnaliseViewModel()),
        ChangeNotifierProvider(create: (_) => CadastroViewModel()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Analisador de Texto Flutter - Sqflite MVVM',
      theme: ThemeData(
        primarySwatch: Colors.blueGrey,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: TelaLogin(),
      debugShowCheckedModeBanner: false,
    );
  }
}