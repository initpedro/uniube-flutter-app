import 'package:flutter/material.dart';
import '../services/store.dart';
import '../theme.dart';

class MonthCalendar extends StatefulWidget {
  const MonthCalendar({
    super.key,
    required this.selected,
    required this.onSelect,
  });

  final DateTime selected;
  final ValueChanged<DateTime> onSelect;

  @override
  State<MonthCalendar> createState() => _MonthCalendarState();
}

class _MonthCalendarState extends State<MonthCalendar> {
  late DateTime _month;

  static const List<String> _meses = [
    'Janeiro',
    'Fevereiro',
    'Março',
    'Abril',
    'Maio',
    'Junho',
    'Julho',
    'Agosto',
    'Setembro',
    'Outubro',
    'Novembro',
    'Dezembro',
  ];

  static const List<String> _semana = [
    'Dom',
    'Seg',
    'Ter',
    'Qua',
    'Qui',
    'Sex',
    'Sáb',
  ];

  @override
  void initState() {
    super.initState();
    _month = DateTime(widget.selected.year, widget.selected.month, 1);
  }

  void _mudarMes(int delta) {
    setState(() => _month = DateTime(_month.year, _month.month + delta, 1));
  }

  bool _mesmoDia(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  @override
  Widget build(BuildContext context) {
    final hoje = DateTime.now();
    final primeiroDiaSemana = _month.weekday % 7;
    final diasNoMes = DateTime(_month.year, _month.month + 1, 0).day;

    final celulas = <Widget>[];
    for (var i = 0; i < primeiroDiaSemana; i++) {
      celulas.add(const SizedBox());
    }
    for (var dia = 1; dia <= diasNoMes; dia++) {
      final data = DateTime(_month.year, _month.month, dia);
      celulas.add(
        _celula(
          data,
          dia,
          _mesmoDia(data, widget.selected),
          _mesmoDia(data, hoje),
          AppStore.instance.hasTasks(data),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 18, 14, 18),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                onPressed: () => _mudarMes(-1),
                icon: const Icon(Icons.chevron_left_rounded, color: kInk),
              ),
              Text(
                '${_meses[_month.month - 1]} ${_month.year}',
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  color: kInk,
                ),
              ),
              IconButton(
                onPressed: () => _mudarMes(1),
                icon: const Icon(Icons.chevron_right_rounded, color: kInk),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Row(
            children: _semana
                .map(
                  (d) => Expanded(
                    child: Center(
                      child: Text(
                        d,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Colors.black45,
                        ),
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: 6),
          GridView.count(
            crossAxisCount: 7,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            children: celulas,
          ),
        ],
      ),
    );
  }

  Widget _celula(
    DateTime data,
    int dia,
    bool selecionado,
    bool hoje,
    bool temTarefa,
  ) {
    return GestureDetector(
      onTap: () => widget.onSelect(data),
      child: Container(
        margin: const EdgeInsets.all(3),
        decoration: BoxDecoration(
          color: selecionado ? kPrimary : Colors.transparent,
          shape: BoxShape.circle,
          border: hoje && !selecionado
              ? Border.all(color: kPrimary, width: 1.6)
              : null,
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '$dia',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: selecionado ? FontWeight.w700 : FontWeight.w500,
                  color: selecionado ? Colors.white : kInk,
                ),
              ),
              if (temTarefa && !selecionado)
                Container(
                  margin: const EdgeInsets.only(top: 2),
                  width: 5,
                  height: 5,
                  decoration: const BoxDecoration(
                    color: kAccent,
                    shape: BoxShape.circle,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
