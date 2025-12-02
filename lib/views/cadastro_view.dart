import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import '../viewmodels/cadastro_viewmodel.dart';
import '../viewmodels/login_viewmodel.dart';
import 'tela_principal.dart';

class CadastroView extends StatefulWidget {
  const CadastroView({super.key});

  @override
  State<CadastroView> createState() => _CadastroViewState();
}

class _CadastroViewState extends State<CadastroView> {
  final _formKey = GlobalKey<FormState>();
  
  final TextEditingController _nomeController = TextEditingController();
  final TextEditingController _cpfController = TextEditingController();
  final TextEditingController _dataNascimentoController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _senhaController = TextEditingController();
  final TextEditingController _confirmaSenhaController = TextEditingController();

  bool _obscureSenha = true;
  bool _obscureConfirmaSenha = true;
  
  final maskFormatter = MaskTextInputFormatter(
    mask: '###.###.###-##', 
    filter: {"#": RegExp(r'[0-9]')},
    type: MaskAutoCompletionType.lazy,
  );

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now().subtract(const Duration(days: 365 * 18)),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() {
        _dataNascimentoController.text = "${picked.day.toString().padLeft(2, '0')}/${picked.month.toString().padLeft(2, '0')}/${picked.year}";
      });
    }
  }

  void _submitForm(CadastroViewModel viewModel, LoginViewModel loginVM) {
    if (_formKey.currentState!.validate()) {
      viewModel.cadastrar(
        nomeCompleto: _nomeController.text,
        cpf: _cpfController.text,
        dataNascimento: _dataNascimentoController.text,
        email: _emailController.text,
        senha: _senhaController.text,
        loginViewModel: loginVM,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final cadastroVM = Provider.of<CadastroViewModel>(context);
    final loginVM = Provider.of<LoginViewModel>(context, listen: false);

    if (cadastroVM.usuarioCadastrado != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => const TelaPrincipal()),
        );
      });
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Cadastro de Usuário'),
        backgroundColor: Colors.teal,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                TextFormField(
                  controller: _nomeController,
                  validator: cadastroVM.validarNomeCompleto,
                  decoration: const InputDecoration(
                    labelText: 'Nome Completo',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.person),
                  ),
                ),
                const SizedBox(height: 15),

                TextFormField(
                  controller: _cpfController,
                  validator: (v) => cadastroVM.validarCampoObrigatorio(v, 'CPF'),
                  keyboardType: TextInputType.number,
                  inputFormatters: [maskFormatter],
                  decoration: const InputDecoration(
                    labelText: 'CPF',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.credit_card),
                  ),
                ),
                const SizedBox(height: 15),

                TextFormField(
                  controller: _dataNascimentoController,
                  validator: (v) => cadastroVM.validarCampoObrigatorio(v, 'Data de Nascimento'),
                  readOnly: true,
                  onTap: () => _selectDate(context),
                  decoration: const InputDecoration(
                    labelText: 'Data de Nascimento',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.calendar_today),
                  ),
                ),
                const SizedBox(height: 15),

                TextFormField(
                  controller: _emailController,
                  validator: cadastroVM.validarEmail,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    labelText: 'E-mail',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.email),
                  ),
                ),
                const SizedBox(height: 15),

                TextFormField(
                  controller: _senhaController,
                  validator: cadastroVM.validarSenha,
                  obscureText: _obscureSenha,
                  onChanged: cadastroVM.checarRegrasDeSenha,
                  decoration: InputDecoration(
                    labelText: 'Senha (mín. 8 caracteres)',
                    border: const OutlineInputBorder(),
                    prefixIcon: const Icon(Icons.lock),
                    suffixIcon: IconButton(
                      icon: Icon(_obscureSenha ? Icons.visibility : Icons.visibility_off),
                      onPressed: () {
                        setState(() {
                          _obscureSenha = !_obscureSenha;
                        });
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 10),

                _buildPasswordValidation(cadastroVM),
                const SizedBox(height: 15),
                
                // CAMPO CORRIGIDO: agora passa a senha original como parâmetro
                TextFormField(
                  controller: _confirmaSenhaController,
                  validator: (value) => cadastroVM.validarConfirmaSenha(value, _senhaController.text),
                  obscureText: _obscureConfirmaSenha,
                  decoration: InputDecoration(
                    labelText: 'Confirmação de Senha',
                    border: const OutlineInputBorder(),
                    prefixIcon: const Icon(Icons.lock),
                    suffixIcon: IconButton(
                      icon: Icon(_obscureConfirmaSenha ? Icons.visibility : Icons.visibility_off),
                      onPressed: () {
                        setState(() {
                          _obscureConfirmaSenha = !_obscureConfirmaSenha;
                        });
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 30),

                // BOTÃO CORRIGIDO: usando senhaValidaGeral
                cadastroVM.isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : ElevatedButton(
                        onPressed: cadastroVM.senhaValidaGeral && (_formKey.currentState?.validate() ?? false)
                          ? () => _submitForm(cadastroVM, loginVM)
                          : null,
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 18),
                          backgroundColor: Colors.teal,
                        ),
                        child: const Text('Cadastrar', style: TextStyle(fontSize: 18)),
                      ),
                
                if (cadastroVM.errorMessage != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 15),
                    child: Text(
                      cadastroVM.errorMessage!,
                      style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPasswordValidation(CadastroViewModel vm) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildValidationRow('Pelo menos uma letra maiúscula (A-Z)', vm.temMaiuscula),
        _buildValidationRow('Pelo menos uma letra minúscula (a-z)', vm.temMinuscula),
        _buildValidationRow('Pelo menos um número (0-9)', vm.temNumero),
        _buildValidationRow('Pelo menos um caractere especial (!@#\$ etc)', vm.temEspecial),
        // CORRIGIDO: usando o novo getter público
        _buildValidationRow('Pelo menos 8 caracteres', vm.senhaLength >= 8),
      ],
    );
  }

  Widget _buildValidationRow(String text, bool isValid) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4.0),
      child: Row(
        children: [
          Icon(
            isValid ? Icons.check_circle : Icons.circle_outlined,
            color: isValid ? Colors.green : Colors.grey,
            size: 16,
          ),
          const SizedBox(width: 8),
          Text(
            text,
            style: TextStyle(
              color: isValid ? Colors.green : Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}