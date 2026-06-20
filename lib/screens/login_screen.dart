import 'package:flutter/material.dart';
import '../services/store.dart';
import '../theme.dart';
import '../widgets/auth_shell.dart';
import 'register_screen.dart';
import 'home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _email = TextEditingController();
  final _senha = TextEditingController();
  String? _erro;

  @override
  void dispose() {
    _email.dispose();
    _senha.dispose();
    super.dispose();
  }

  void _entrar() {
    final ok = AppStore.instance.login(
      email: _email.text,
      password: _senha.text,
    );
    if (!ok) {
      setState(() => _erro = 'Email ou senha incorretos.');
      return;
    }
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const HomeScreen()),
    );
  }

  void _irParaCadastro() {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const RegisterScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AuthShell(
      title: 'Que bom ter você aqui',
      subtitle: 'Entre para organizar as tarefas do seu dia.',
      fields: [
        LabeledField(
          label: 'Email',
          controller: _email,
          keyboard: TextInputType.emailAddress,
        ),
        const SizedBox(height: 18),
        LabeledField(label: 'Senha', controller: _senha, obscure: true),
        if (_erro != null) ...[
          const SizedBox(height: 14),
          Text(
            _erro!,
            style: const TextStyle(color: kAccent, fontWeight: FontWeight.w500),
          ),
        ],
      ],
      action: ElevatedButton(onPressed: _entrar, child: const Text('Entrar')),
      footer: TextButton(
        onPressed: _irParaCadastro,
        child: const Text.rich(
          TextSpan(
            text: 'Não tem conta? ',
            style: TextStyle(color: Colors.black54),
            children: [
              TextSpan(
                text: 'Cadastre-se',
                style: TextStyle(color: kPrimary, fontWeight: FontWeight.w700),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
