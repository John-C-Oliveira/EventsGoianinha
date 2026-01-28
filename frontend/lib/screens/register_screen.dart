import 'package:flutter/material.dart';
import '../services/api_service.dart';

class RegisterScreen extends StatefulWidget {
  final VoidCallback onRegisterSuccess;

  const RegisterScreen({Key? key, required this.onRegisterSuccess})
      : super(key: key);

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final nomeController = TextEditingController();
  final emailController = TextEditingController();
  final senhaController = TextEditingController();
  final confirmaController = TextEditingController();

  String tipoUsuario = 'USUARIO_COMUM';
  bool isLoading = false;
  String? errorMessage;

  @override
  void dispose() {
    nomeController.dispose();
    emailController.dispose();
    senhaController.dispose();
    confirmaController.dispose();
    super.dispose();
  }

  void handleRegister() async {
    if (senhaController.text != confirmaController.text) {
      setState(() {
        errorMessage = 'Senhas não conferem';
      });
      return;
    }

    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    final result = await ApiService.register(
      nome: nomeController.text,
      email: emailController.text,
      senha: senhaController.text,
      tipo: tipoUsuario,
    );

    if (!mounted) return;

    if (result['success']) {
      widget.onRegisterSuccess();
    } else {
      setState(() {
        errorMessage = result['error'];
      });
    }

    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Cadastro'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (errorMessage != null)
                  Container(
                    padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.red.shade50,
                      border: Border.all(color: Colors.red),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      errorMessage!,
                      style: TextStyle(color: Colors.red),
                    ),
                  ),
                SizedBox(height: 24),
                TextField(
                  controller: nomeController,
                  decoration: InputDecoration(
                    labelText: 'Nome',
                    prefixIcon: Icon(Icons.person),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  enabled: !isLoading,
                ),
                SizedBox(height: 16),
                TextField(
                  controller: emailController,
                  decoration: InputDecoration(
                    labelText: 'Email',
                    prefixIcon: Icon(Icons.email),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  keyboardType: TextInputType.emailAddress,
                  enabled: !isLoading,
                ),
                SizedBox(height: 16),
                TextField(
                  controller: senhaController,
                  decoration: InputDecoration(
                    labelText: 'Senha',
                    prefixIcon: Icon(Icons.lock),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  obscureText: true,
                  enabled: !isLoading,
                ),
                SizedBox(height: 16),
                TextField(
                  controller: confirmaController,
                  decoration: InputDecoration(
                    labelText: 'Confirmar Senha',
                    prefixIcon: Icon(Icons.lock),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  obscureText: true,
                  enabled: !isLoading,
                ),
                SizedBox(height: 24),
                Text('Tipo de Usuário:'),
                SizedBox(height: 12),
                SegmentedButton<String>(
                  segments: [
                    ButtonSegment(
                      value: 'USUARIO_COMUM',
                      label: Text('Usuário'),
                    ),
                    ButtonSegment(
                      value: 'ESTABELECIMENTO',
                      label: Text('Estabelecimento'),
                    ),
                  ],
                  selected: {tipoUsuario},
                  onSelectionChanged: (value) {
                    setState(() {
                      tipoUsuario = value.first;
                    });
                  },
                ),
                SizedBox(height: 32),
                FilledButton(
                  onPressed: isLoading ? null : handleRegister,
                  child: isLoading
                      ? SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : Text('Cadastrar'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
