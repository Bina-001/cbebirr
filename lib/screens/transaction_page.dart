import 'package:cbebirrbybr7/constants.dart';
import 'package:cbebirrbybr7/l10n/strings.dart';
import 'package:cbebirrbybr7/models/action_spec.dart';
import 'package:cbebirrbybr7/screens/lucky_draw_page.dart';
import 'package:cbebirrbybr7/state/app_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Opens the right screen for a quick action / service.
void openAction(BuildContext context, ActionSpec spec, {String? bank}) {
  Navigator.of(context).push(MaterialPageRoute(
    builder: (_) => spec.isGame
        ? const LuckyDrawPage()
        : TransactionPage(spec: spec, initialBank: bank),
  ));
}

Future<String?> showPinDialog(BuildContext context, {String? title}) {
  final controller = TextEditingController();
  return showDialog<String>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(title ?? 'Enter PIN'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: controller,
            autofocus: true,
            obscureText: true,
            keyboardType: TextInputType.number,
            maxLength: 4,
            textAlign: TextAlign.center,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            decoration: const InputDecoration(counterText: ''),
            onSubmitted: (v) => Navigator.pop(ctx, v),
          ),
          const Text('Demo PIN: 1234',
              style: TextStyle(fontSize: 11, color: Colors.grey)),
        ],
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(ctx), child: Text(t('Cancel'))),
        TextButton(
          onPressed: () => Navigator.pop(ctx, controller.text),
          child: Text(t('Confirm')),
        ),
      ],
    ),
  );
}

class TransactionPage extends StatefulWidget {
  final ActionSpec spec;
  final String? initialBank;
  const TransactionPage({super.key, required this.spec, this.initialBank});

  @override
  State<TransactionPage> createState() => _TransactionPageState();
}

class _TransactionPageState extends State<TransactionPage> {
  final _formKey = GlobalKey<FormState>();
  final _target = TextEditingController();
  final _amount = TextEditingController();
  String? _bank;
  DateTime? _date;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    _bank = widget.initialBank ??
        (widget.spec.kind == TargetKind.bank ? kBanks.first : null);
  }

  @override
  void dispose() {
    _target.dispose();
    _amount.dispose();
    super.dispose();
  }

  void _snack(String msg) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(msg)));
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final d = await showDatePicker(
      context: context,
      initialDate: now.add(const Duration(days: 1)),
      firstDate: now,
      lastDate: now.add(const Duration(days: 365)),
    );
    if (d != null) setState(() => _date = d);
  }

  Future<void> _submit() async {
    final spec = widget.spec;
    final state = AppState.instance;
    if (!_formKey.currentState!.validate()) return;
    if (spec.pickDate && _date == null) {
      _snack('Please choose a payment date');
      return;
    }
    final amount = double.parse(_amount.text.trim());
    if (spec.debit && spec.affectsBalance && amount > state.balance) {
      _snack('Insufficient balance');
      return;
    }
    if (spec.debit) {
      final pin = await showPinDialog(context);
      if (pin == null || !mounted) return;
      if (!state.verifyPin(pin)) {
        _snack('Incorrect PIN');
        return;
      }
    }
    setState(() => _busy = true);
    await Future<void>.delayed(const Duration(milliseconds: 600));
    if (!mounted) return;

    var detail = _target.text.trim();
    if (spec.kind == TargetKind.bank) detail = '$_bank • $detail';
    if (spec.pickDate) {
      detail = '$detail • ${_date!.day}/${_date!.month}/${_date!.year}';
    }
    final tx = state.record(
      title: spec.label,
      detail: detail,
      amount: amount,
      isDebit: spec.debit,
      affectsBalance: spec.affectsBalance,
      status: spec.status,
    );
    setState(() => _busy = false);

    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        icon: const Icon(Icons.check_circle, color: Colors.green, size: 48),
        title: Text(tx.status == 'Completed' ? 'Successful' : tx.status),
        content: Text(
          '${spec.label}\nETB ${formatMoney(amount)}\n${tx.detail}\n\nRef: ${tx.ref}',
          textAlign: TextAlign.center,
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('OK')),
        ],
      ),
    );
    if (mounted) Navigator.pop(context);
  }

  String? _validateTarget(String? v) {
    final value = (v ?? '').trim();
    if (value.isEmpty) return 'Required';
    if (widget.spec.kind == TargetKind.phone &&
        !RegExp(r'^(\+251|0)?[79]\d{8}$').hasMatch(value)) {
      return 'Enter a valid phone number (e.g. 0911223344)';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final spec = widget.spec;
    final state = AppState.instance;
    return Scaffold(
      appBar: AppBar(
        title: Text(t(spec.label)),
        backgroundColor: kPurple,
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Center(
              child: CircleAvatar(
                radius: 32,
                backgroundColor: kPurple.withOpacity(0.1),
                child: Icon(spec.icon, color: kPurple, size: 28),
              ),
            ),
            const SizedBox(height: 8),
            if (spec.debit)
              Center(
                child: Text(
                  'Available: ETB ${formatMoney(state.balance)}',
                  style: const TextStyle(color: Colors.grey),
                ),
              ),
            const SizedBox(height: 20),
            Form(
              key: _formKey,
              child: Column(
                children: [
                  if (spec.kind == TargetKind.bank) ...[
                    DropdownButtonFormField<String>(
                      value: _bank,
                      isExpanded: true,
                      decoration: const InputDecoration(
                        labelText: 'Bank',
                        border: OutlineInputBorder(),
                      ),
                      items: kBanks
                          .map((b) => DropdownMenuItem(value: b, child: Text(b)))
                          .toList(),
                      onChanged: (v) => setState(() => _bank = v),
                    ),
                    const SizedBox(height: 16),
                  ],
                  TextFormField(
                    controller: _target,
                    keyboardType: spec.kind == TargetKind.phone
                        ? TextInputType.phone
                        : spec.kind == TargetKind.bank
                            ? TextInputType.number
                            : TextInputType.text,
                    decoration: InputDecoration(
                      labelText: spec.targetLabel,
                      border: const OutlineInputBorder(),
                    ),
                    validator: _validateTarget,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _amount,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d{0,2}')),
                    ],
                    decoration: InputDecoration(
                      labelText: t('Amount (ETB)'),
                      border: const OutlineInputBorder(),
                    ),
                    validator: (v) {
                      final n = double.tryParse((v ?? '').trim());
                      if (n == null || n <= 0) return 'Enter a valid amount';
                      return null;
                    },
                  ),
                  if (spec.pickDate) ...[
                    const SizedBox(height: 16),
                    OutlinedButton.icon(
                      onPressed: _pickDate,
                      icon: const Icon(Icons.calendar_month),
                      label: Text(_date == null
                          ? 'Choose payment date'
                          : '${_date!.day}/${_date!.month}/${_date!.year}'),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 28),
            SizedBox(
              height: 48,
              child: FilledButton(
                style: FilledButton.styleFrom(backgroundColor: kPurple),
                onPressed: _busy ? null : _submit,
                child: _busy
                    ? const SizedBox(
                        width: 22,
                        height: 22,
                        child: CircularProgressIndicator(
                            strokeWidth: 2, color: Colors.white),
                      )
                    : Text(t('Confirm')),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
