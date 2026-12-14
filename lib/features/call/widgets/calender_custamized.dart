import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

Future<DateTime?> showCustomDatePicker(
    BuildContext context, {
      DateTime? initialDate,
      required DateTime firstDate,
      required DateTime lastDate,
    }) {
  return showDialog<DateTime>(
    context: context,
    builder: (_) => CustomDatePickerDialog(
      initialDate: initialDate,
      firstDate: firstDate,
      lastDate: lastDate,
    ),
  );
}

class CustomDatePickerDialog extends StatefulWidget {
  const CustomDatePickerDialog({
    super.key,
    this.initialDate,
    required this.firstDate,
    required this.lastDate,
  });

  final DateTime? initialDate;
  final DateTime firstDate;
  final DateTime lastDate;

  @override
  State<CustomDatePickerDialog> createState() => _CustomDatePickerDialogState();
}

class _CustomDatePickerDialogState extends State<CustomDatePickerDialog> {
  static const _lavender = Color(0xFFE8E8F8);
  static const _selectedBg = Color(0xFF2B2B2B);
  static const _primary = Color(0xFF1D1DB5);
  static const _disabledBtn = Color(0xFFC5CCDB);
  static const _fieldBorder = Color(0xFF5B5BD6);

  static const _months = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
  ];
  static const _weekDays = ['Su', 'Mo', 'Tu', 'We', 'Th', 'Fr', 'Sa'];

  late DateTime _visibleMonth;
  DateTime? _selected;
  final _controller = TextEditingController();

  DateTime _only(DateTime d) => DateTime(d.year, d.month, d.day);

  @override
  void initState() {
    super.initState();
    _selected = widget.initialDate == null ? null : _only(widget.initialDate!);
    final base = _selected ?? _only(DateTime.now());
    _visibleMonth = DateTime(base.year, base.month);
    if (_selected != null) _controller.text = _format(_selected!);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  String _format(DateTime d) =>
      '${d.day.toString().padLeft(2, '0')}-${d.month.toString().padLeft(2, '0')}-${d.year}';

  bool _isEnabled(DateTime d) =>
      !d.isBefore(_only(widget.firstDate)) && !d.isAfter(_only(widget.lastDate));

  void _selectDate(DateTime d) {
    setState(() {
      _selected = d;
      _visibleMonth = DateTime(d.year, d.month);
      _controller.text = _format(d);
    });
  }

  void _onTyped(String v) {
    if (v.length != 10) {
      if (_selected != null) setState(() => _selected = null);
      return;
    }
    final p = v.split('-');
    final d = int.parse(p[0]), m = int.parse(p[1]), y = int.parse(p[2]);
    final parsed = DateTime(y, m, d);
    final valid = parsed.day == d && parsed.month == m && _isEnabled(parsed);
    setState(() {
      _selected = valid ? parsed : null;
      if (valid) _visibleMonth = DateTime(y, m);
    });
  }

  void _changeMonth(int delta) {
    final next = DateTime(_visibleMonth.year, _visibleMonth.month + delta);
    final first = DateTime(widget.firstDate.year, widget.firstDate.month);
    final last = DateTime(widget.lastDate.year, widget.lastDate.month);
    if (next.isBefore(first) || next.isAfter(last)) return;
    setState(() => _visibleMonth = next);
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      insetPadding: const EdgeInsets.symmetric(horizontal: 20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Date',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
                  InkWell(
                    onTap: () => Navigator.pop(context),
                    child: const Icon(Icons.close, size: 22),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: _lavender,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Container(
                  padding: const EdgeInsets.fromLTRB(10, 12, 10, 14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: const Color(0xFFE0E0E0)),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _header(),
                      const SizedBox(height: 14),
                      _weekHeader(),
                      const SizedBox(height: 6),
                      _daysGrid(),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 28),
              SizedBox(
                width: 165,
                height: 40,
                child: TextField(
                  controller: _controller,
                  textAlign: TextAlign.center,
                  keyboardType: TextInputType.number,
                  inputFormatters: [_DateInputFormatter()],
                  onChanged: _onTyped,
                  style: const TextStyle(fontSize: 16),
                  decoration: InputDecoration(
                    hintText: 'DD-MM-YYYY',
                    contentPadding: EdgeInsets.zero,
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(2),
                      borderSide: const BorderSide(color: _fieldBorder),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(2),
                      borderSide: const BorderSide(color: _fieldBorder, width: 1.5),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 26),
              SizedBox(
                width: 122,
                height: 44,
                child: ElevatedButton(
                  onPressed:
                  _selected == null ? null : () => Navigator.pop(context, _selected),
                  style: ElevatedButton.styleFrom(
                    elevation: 0,
                    backgroundColor: _primary,
                    disabledBackgroundColor: _disabledBtn,
                    foregroundColor: Colors.white,
                    disabledForegroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4)),
                  ),
                  child: const Text('Done'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _header() {
    final years = [
      for (int y = widget.firstDate.year; y <= widget.lastDate.year; y++) y
    ];
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        InkWell(
          onTap: () => _changeMonth(-1),
          child: const Icon(Icons.chevron_left, size: 22),
        ),
        Row(
          children: [
            _dropBox<int>(
              value: _visibleMonth.month,
              items: [
                for (int i = 1; i <= 12; i++)
                  DropdownMenuItem(value: i, child: Text(_months[i - 1])),
              ],
              onChanged: (m) => setState(
                      () => _visibleMonth = DateTime(_visibleMonth.year, m!)),
            ),
            const SizedBox(width: 6),
            _dropBox<int>(
              value: _visibleMonth.year,
              hideIcon: true,
              items: [
                for (final y in years)
                  DropdownMenuItem(value: y, child: Text('$y')),
              ],
              onChanged: (y) => setState(
                      () => _visibleMonth = DateTime(y!, _visibleMonth.month)),
            ),
          ],
        ),
        InkWell(
          onTap: () => _changeMonth(1),
          child: const Icon(Icons.chevron_right, size: 22),
        ),
      ],
    );
  }

  Widget _dropBox<T>({
    required T value,
    required List<DropdownMenuItem<T>> items,
    required ValueChanged<T?> onChanged,
    bool hideIcon = false,
  }) {
    return Container(
      height: 24,
      padding: const EdgeInsets.symmetric(horizontal: 6),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFD0D0D0)),
        borderRadius: BorderRadius.circular(4),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<T>(
          value: value,
          items: items,
          onChanged: onChanged,
          isDense: true,
          icon: hideIcon ? const SizedBox.shrink() : const Icon(Icons.keyboard_arrow_down, size: 14),
          style: const TextStyle(fontSize: 11, color: Colors.black),
          dropdownColor: Colors.white,
        ),
      ),
    );
  }

  Widget _weekHeader() {
    return Row(
      children: _weekDays
          .map((d) => Expanded(
        child: Center(
          child: Text(d,
              style: const TextStyle(fontSize: 9, color: Colors.black54)),
        ),
      ))
          .toList(),
    );
  }

  Widget _daysGrid() {
    final y = _visibleMonth.year, m = _visibleMonth.month;
    final offset = DateTime(y, m, 1).weekday % 7; // Sunday = 0
    final daysInMonth = DateTime(y, m + 1, 0).day;
    final total = ((offset + daysInMonth) / 7).ceil() * 7;

    final rows = <Widget>[];
    for (int r = 0; r < total ~/ 7; r++) {
      final cells = <Widget>[];
      for (int c = 0; c < 7; c++) {
        final index = r * 7 + c;
        final day = index - offset + 1;
        if (day < 1) {
          cells.add(const Expanded(child: SizedBox(height: 29)));
        } else if (day > daysInMonth) {
          cells.add(Expanded(
            child: Center(
              child: Text('${day - daysInMonth}',
                  style: const TextStyle(fontSize: 11, color: Colors.black26)),
            ),
          ));
        } else {
          cells.add(Expanded(child: _dayCell(DateTime(y, m, day))));
        }
      }
      rows.add(Padding(
        padding: const EdgeInsets.symmetric(vertical: 2),
        child: Row(children: cells),
      ));
    }
    return Column(children: rows);
  }

  Widget _dayCell(DateTime date) {
    final isSel = _selected != null && _selected == date;
    final enabled = _isEnabled(date);
    return GestureDetector(
      onTap: enabled ? () => _selectDate(date) : null,
      child: Center(
        child: Container(
          width: 28,
          height: 28,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: isSel ? _selectedBg : Colors.transparent,
            borderRadius: BorderRadius.circular(6),
          ),
          child: Text(
            '${date.day}',
            style: TextStyle(
              fontSize: 11,
              color: isSel
                  ? Colors.white
                  : enabled
                  ? Colors.black
                  : Colors.black26,
            ),
          ),
        ),
      ),
    );
  }
}

/// Auto-adds "-" while typing: 09-09-2026
class _DateInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    final digits = newValue.text.replaceAll(RegExp(r'\D'), '');
    final limited = digits.length > 8 ? digits.substring(0, 8) : digits;
    final buffer = StringBuffer();
    for (int i = 0; i < limited.length; i++) {
      if (i == 2 || i == 4) buffer.write('-');
      buffer.write(limited[i]);
    }
    final text = buffer.toString();
    return TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }
}