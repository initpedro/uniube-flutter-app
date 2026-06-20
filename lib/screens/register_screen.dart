import 'package:flutter/material.dart';
import '../services/store.dart';
import '../theme.dart';
import '../widgets/auth_shell.dart';
import 'home_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _nome = TextEditingController();
  final _email = TextEditingController();
  final _ra = TextEditingController();
  final _senha = TextEditingController();
  String? _erro;

  @override
  void dispose() {
    _nome.dispose();
    _email.dispose();
    _ra.dispose();
    _senha.dispose();
    super.dispose();
  }

  void _cadastrar() {
    if (_nome.text.trim().isEmpty ||
        _email.text.trim().isEmpty ||
        _ra.text.trim().isEmpty ||
        _senha.text.isEmpty) {
      setState(() => _erro = 'Preencha todos os campos.');
      return;
    }
    final ok = AppStore.instance.register(
      name: _nome.text,
      email: _email.text,
      ra: _ra.text,
      password: _senha.text,
    );
    if (!ok) {
      setState(() => _erro = 'Este email já está cadastrado.');
      return;
    }
    AppStore.instance.login(email: _email.text, password: _senha.text);
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const HomeScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return AuthShell(
      title: 'Criar sua conta',
      subtitle: 'Leva menos de um minuto para começar.',
      fields: [
        LabeledField(label: 'Nome', controller: _nome),
        const SizedBox(height: 18),
        LabeledField(
          label: 'Email',
          controller: _email,
          keyboard: TextInputType.emailAddress,
        ),
        const SizedBox(height: 18),
        LabeledField(
          label: 'RA',
          controller: _ra,
          keyboard: TextInputType.number,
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
      action: ElevatedButton(
        onPressed: _cadastrar,
        child: const Text('Cadastrar'),
      ),
      footer: TextButton(
        onPressed: () => Navigator.of(context).pop(),
        child: const Text.rich(
          TextSpan(
            text: 'Já tem conta? ',
            style: TextStyle(color: Colors.black54),
            children: [
              TextSpan(
                text: 'Entrar',
                style: TextStyle(color: kPrimary, fontWeight: FontWeight.w700),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
