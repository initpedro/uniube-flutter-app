import 'package:flutter/material.dart';
import '../models/task.dart';
import '../services/store.dart';
import '../theme.dart';
import '../widgets/task_tile.dart';

class DayTasksScreen extends StatefulWidget {
  const DayTasksScreen({super.key, required this.day});

  final DateTime day;

  @override
  State<DayTasksScreen> createState() => _DayTasksScreenState();
}

class _DayTasksScreenState extends State<DayTasksScreen> {
  String get _dataLabel {
    final d = widget.day.day.toString().padLeft(2, '0');
    final m = widget.day.month.toString().padLeft(2, '0');
    return '$d/$m/${widget.day.year}';
  }

  Future<String?> _dialogoTarefa({
    required String titulo,
    required String acao,
    String inicial = '',
  }) {
    final controller = TextEditingController(text: inicial);
    return showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        titlePadding: const EdgeInsets.fromLTRB(24, 26, 24, 4),
        contentPadding: const EdgeInsets.fromLTRB(24, 16, 24, 8),
        actionsPadding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
        title: Text(
          titulo,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: kInk),
        ),
        content: SizedBox(
          width: double.maxFinite,
          child: TextField(
            controller: controller,
            autofocus: true,
            textCapitalization: TextCapitalization.sentences,
            minLines: 2,
            maxLines: 4,
            decoration: const InputDecoration(hintText: 'O que precisa ser feito?'),
            onSubmitted: (value) => Navigator.of(ctx).pop(value),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(ctx).pop(controller.text),
            child: Text(acao),
          ),
        ],
      ),
    );
  }

  Future<void> _adicionar() async {
    final titulo = await _dialogoTarefa(
      titulo: 'Nova tarefa',
      acao: 'Adicionar tarefa',
    );
    if (titulo != null && titulo.trim().isNotEmpty) {
      AppStore.instance.addTask(widget.day, titulo);
    }
  }

  Future<void> _editar(Task task) async {
    final titulo = await _dialogoTarefa(
      titulo: 'Editar tarefa',
      acao: 'Salvar',
      inicial: task.title,
    );
    if (titulo != null && titulo.trim().isNotEmpty) {
      AppStore.instance.editTask(widget.day, task, titulo);
    }
  }

  Future<void> _remover(Task task) async {
    final confirmar = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        titlePadding: const EdgeInsets.fromLTRB(24, 26, 24, 4),
        contentPadding: const EdgeInsets.fromLTRB(24, 12, 24, 8),
        actionsPadding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
        title: const Text(
          'Remover tarefa',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: kInk),
        ),
        content: Text(
          'Tem certeza que deseja remover "${task.title}"?',
          style: const TextStyle(fontSize: 15, color: Colors.black87),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: kAccent),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Remover'),
          ),
        ],
      ),
    );
    if (confirmar == true) {
      AppStore.instance.removeTask(widget.day, task);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: _adicionar,
        backgroundColor: kAccent,
        child: const Icon(Icons.add, color: Colors.white, size: 30),
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _header(),
            Expanded(
              child: ListenableBuilder(
                listenable: AppStore.instance,
                builder: (context, _) {
                  final tasks = AppStore.instance.tasksOf(widget.day);
                  if (tasks.isEmpty) {
                    return _vazio();
                  }
                  return ListView.separated(
                    padding: const EdgeInsets.fromLTRB(20, 22, 20, 100),
                    itemCount: tasks.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (context, i) {
                      final task = tasks[i];
                      return TaskTile(
                        task: task,
                        onToggle: () =>
                            AppStore.instance.toggleTask(widget.day, task),
                        onEdit: () => _editar(task),
                        onRemove: () => _remover(task),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _header() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(8, 8, 24, 26),
      decoration: const BoxDecoration(
        gradient: kHeaderGradient,
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(32)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              IconButton(
                onPressed: () => Navigator.of(context).pop(),
                icon: const Icon(Icons.arrow_back_rounded, color: Colors.white),
              ),
              const Text(
                'Minhas tarefas',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(left: 16, top: 4),
            child: Row(
              children: [
                const Icon(Icons.event_rounded, color: Colors.white, size: 18),
                const SizedBox(width: 8),
                Text(
                  'Dia $_dataLabel',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _vazio() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.task_alt_rounded, size: 64, color: kPrimary.withOpacity(0.3)),
          const SizedBox(height: 16),
          const Text(
            'Nenhuma tarefa para este dia',
            style: TextStyle(color: Colors.black54, fontSize: 16),
          ),
          const SizedBox(height: 6),
          const Text(
            'Toque no botão de mais para adicionar',
            style: TextStyle(color: Colors.black38, fontSize: 14),
          ),
        ],
      ),
    );
  }
}
