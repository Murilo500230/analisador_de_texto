import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/login_viewmodel.dart';
import 'tela_analise.dart';
import 'tela_perfil.dart';

class TelaPrincipal extends StatelessWidget {
  const TelaPrincipal({super.key});

  @override
  Widget build(BuildContext context) {
    // Requisito: Exibir o nome do usuário logado
    final loginVM = Provider.of<LoginViewModel>(context, listen: false);
    final nomeUsuario = loginVM.usuarioLogado?.nomeCompleto.split(' ').first ?? 'Usuário';

    return DefaultTabController(
      length: 2, // Abas: Análise e Perfil
      child: Scaffold(
        appBar: AppBar(
          title: Text('Analisador de Texto - Bem-vindo, $nomeUsuario!'),
          backgroundColor: Colors.blueGrey,
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.analytics), text: 'Análise'),
              Tab(icon: Icon(Icons.person), text: 'Perfil'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            TelaAnalise(), // Conteúdo da primeira aba
            TelaPerfil(),   // Conteúdo da segunda aba
          ],
        ),
      ),
    );
  }
}