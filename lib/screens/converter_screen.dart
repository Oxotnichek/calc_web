import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../logic/currency.dart';
import '../main.dart';
import '../widgets/responsive_body.dart';

const _prefsFromKey = 'converter_from';
const _prefsToKey = 'converter_to';

class ConverterScreen extends StatefulWidget {
  const ConverterScreen({super.key});

  @override
  State<ConverterScreen> createState() => _ConverterScreenState();
}

class _ConverterScreenState extends State<ConverterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _amountController = TextEditingController();
  String _from = 'USD';
  String _to = 'RUB';
  bool _prefsLoaded = false;

  @override
  void initState() {
    super.initState();
    _loadPrefs();
  }

  Future<void> _loadPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final from = prefs.getString(_prefsFromKey);
    final to = prefs.getString(_prefsToKey);
    if (!mounted) return;
    setState(() {
      if (findCurrency(from) != null) _from = from!;
      if (findCurrency(to) != null) _to = to!;
      _prefsLoaded = true;
    });
  }

  Future<void> _savePrefs() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_prefsFromKey, _from);
    await prefs.setString(_prefsToKey, _to);
  }

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  String? _amountValidator(String? value) {
    if (value == null || value.trim().isEmpty) return 'Введите сумму';
    final parsed = double.tryParse(value.replaceAll(',', '.'));
    if (parsed == null) return 'Это не число';
    if (parsed < 0) return 'Сумма не может быть отрицательной';
    return null;
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    final amount = _amountController.text.replaceAll(',', '.');
    _savePrefs();
    context.go(
      '/converter/result?amount=$amount&from=$_from&to=$_to',
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Конвертер валют'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/'),
        ),
        actions: [
          IconButton(
            tooltip: 'Сменить тему',
            onPressed: () => themeController.toggle(),
            icon: Icon(
              themeController.isDark ? Icons.light_mode : Icons.dark_mode,
            ),
          ),
        ],
      ),
      body: ResponsiveBody(
        child: !_prefsLoaded
            ? const Center(child: CircularProgressIndicator())
            : Form(
                key: _formKey,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    DropdownButtonFormField<String>(
                      initialValue: _from,
                      decoration: const InputDecoration(
                        labelText: 'Из валюты',
                        border: OutlineInputBorder(),
                      ),
                      items: kCurrencies
                          .map(
                            (c) => DropdownMenuItem(
                              value: c.code,
                              child: Text('${c.code} — ${c.name}'),
                            ),
                          )
                          .toList(),
                      onChanged: (value) {
                        if (value == null) return;
                        setState(() => _from = value);
                        _savePrefs();
                      },
                    ),
                    const SizedBox(height: 16),
                    DropdownButtonFormField<String>(
                      initialValue: _to,
                      decoration: const InputDecoration(
                        labelText: 'В валюту',
                        border: OutlineInputBorder(),
                      ),
                      items: kCurrencies
                          .map(
                            (c) => DropdownMenuItem(
                              value: c.code,
                              child: Text('${c.code} — ${c.name}'),
                            ),
                          )
                          .toList(),
                      onChanged: (value) {
                        if (value == null) return;
                        setState(() => _to = value);
                        _savePrefs();
                      },
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _amountController,
                      decoration: const InputDecoration(
                        labelText: 'Сумма',
                        border: OutlineInputBorder(),
                      ),
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      validator: _amountValidator,
                    ),
                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        onPressed: _submit,
                        child: const Text('Конвертировать'),
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}
