import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/login_viewmodel.dart';
import 'cadastro_view.dart';
import 'tela_principal.dart'; // Importa a nova tela principal

class TelaLogin extends StatelessWidget {
  TelaLogin({super.key});

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _senhaController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<LoginViewModel>(context);

    // Se o login for bem-sucedido, navega para a tela Principal
    if (viewModel.usuarioLogado != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        // Usa pushReplacement para que o usuário não possa voltar
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => const TelaPrincipal()),
        );
      });
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Analisador de Texto - Login'),
        backgroundColor: Colors.blueGrey,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              const Icon(Icons.lock_open, size: 80, color: Colors.blueGrey),
              const SizedBox(height: 30),
              
              TextFormField(
                controller: _emailController,
                decoration: const InputDecoration(
                  labelText: 'E-mail',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.email),
                ),
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 20),
              
              TextFormField(
                controller: _senhaController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Senha',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.lock),
                ),
              ),
              const SizedBox(height: 30),
              
              viewModel.isLoading
                  ? const CircularProgressIndicator()
                  : ElevatedButton(
                      onPressed: () {
                        viewModel.login(_emailController.text, _senhaController.text);
                      },
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                        backgroundColor: Colors.blueGrey,
                      ),
                      child: const Text(
                        'Entrar',
                        style: TextStyle(fontSize: 18),
                      ),
                    ),
              
              if (viewModel.errorMessage != null)
                Padding(
                  padding: const EdgeInsets.only(top: 15),
                  child: Text(
                    viewModel.errorMessage!,
                    style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
                  ),
                ),

              // Link para Cadastro (Requisito Funcional)
              const SizedBox(height: 20),
              TextButton(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (context) => const CadastroView()),
                  );
                },
                child: const Text('Ainda não tem conta? Cadastre-se!'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}