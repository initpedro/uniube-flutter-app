import 'package:flutter/material.dart';
import '../app_info.dart';
import '../services/store.dart';
import '../theme.dart';
import '../widgets/month_calendar.dart';
import '../widgets/watermark.dart';
import 'day_tasks_screen.dart';
import 'login_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  DateTime _selected = DateTime.now();

  Future<void> _abrirDia() async {
    await Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => DayTasksScreen(day: _selected)),
    );
    if (mounted) {
      setState(() {});
    }
  }

  void _sair() {
    AppStore.instance.logout();
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = AppStore.instance.currentUser;
    final nome = (user != null && user.name.isNotEmpty) ? user.name : 'aluno';
    final ra = (user != null && user.ra.isNotEmpty) ? user.ra : kStudentRa;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            _header(nome, ra),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 28),
                child: Column(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(24),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 18,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: MonthCalendar(
                        selected: _selected,
                        onSelect: (d) => setState(() => _selected = d),
                      ),
                    ),
                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _abrirDia,
                        child: const Text('Selecionar o dia'),
                      ),
                    ),
                    const SizedBox(height: 18),
                    const Watermark(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _header(String nome, String ra) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(24, 22, 12, 28),
      decoration: const BoxDecoration(
        gradient: kHeaderGradient,
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(32)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Bem vindo, $nome!',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'RA $ra',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.85),
                    fontSize: 13,
                    letterSpacing: 0.5,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: _sair,
            icon: const Icon(Icons.logout_rounded, color: Colors.white),
            tooltip: 'Sair',
          ),
        ],
      ),
    );
  }
}
