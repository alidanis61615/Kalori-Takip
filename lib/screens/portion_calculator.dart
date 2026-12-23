import 'package:flutter/material.dart';
import '../models/food.dart';
import '../models/portion_input.dart';

/// A standalone calculation. Nothing is added until the existing meal editor
/// is explicitly confirmed.
class PortionCalculator extends StatefulWidget {
  const PortionCalculator({super.key, required this.date});
  final String date;
  @override
  State<PortionCalculator> createState() => _PortionCalculatorState();
}

class _PortionCalculatorState extends State<PortionCalculator> {
  final name = TextEditingController();
  final fields = [
    TextEditingController(text: '100'),
    TextEditingController(),
    TextEditingController(text: '0'),
    TextEditingController(text: '0'),
    TextEditingController(text: '0'),
  ];
  static const labels = [
    'Porsiyon (gram)',
    'Enerji (kcal / 100 g)',
    'Protein (g / 100 g)',
    'Karbonhidrat (g / 100 g)',
    'Yağ (g / 100 g)',
  ];

  @override
  void dispose() {
    name.dispose();
    for (final field in fields) {
      field.dispose();
    }
    super.dispose();
  }

  void reset() {
    name.clear();
    for (var i = 0; i < fields.length; i++) {
      fields[i].text = i == 0 ? '100' : i == 1 ? '' : '0';
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final input = PortionInput.parse(fields.map((field) => field.text).toList());
    final Food? result = input?.toFood(name: name.text, date: widget.date);
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Porsiyon hesaplayıcı'),
        actions: [
          IconButton(
            tooltip: 'Hesaplamayı sıfırla',
            onPressed: reset,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
          children: [
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: colors.primaryContainer,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Porsiyon sonucu', style: TextStyle(color: colors.onPrimaryContainer)),
                  const SizedBox(height: 8),
                  Text(result == null ? '— kcal' : '${result.energy.toStringAsFixed(1)} kcal',
                    key: const ValueKey('portion-energy'),
                    style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                      color: colors.onPrimaryContainer, fontWeight: FontWeight.w700)),
                  Text(result == null ? 'Geçerli porsiyon ve etiket değerleri girin.'
                    : '${result.grams.toStringAsFixed(1)} g porsiyon • yaklaşık değer',
                    style: TextStyle(color: colors.onPrimaryContainer)),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final metric in [
                        ('Protein', result?.p), ('Karbonhidrat', result?.c), ('Yağ', result?.f),
                      ])
                        Chip(label: Text('${metric.$1}: ${metric.$2?.toStringAsFixed(1) ?? "—"} g')),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Text('Besin etiketi', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 6),
            const Text('100 g başına etiket değerlerini ve porsiyon ağırlığını gir. Sonuç kaydedilmez.'),
            const SizedBox(height: 14),
            TextField(
              controller: name,
              textCapitalization: TextCapitalization.sentences,
              decoration: const InputDecoration(labelText: 'Besin adı (isteğe bağlı)'),
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 12),
            for (var i = 0; i < fields.length; i++) ...[
              TextField(
                controller: fields[i],
                key: ValueKey('portion-field-$i'),
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(
                  labelText: labels[i],
                  errorText: fields[i].text.isEmpty || PortionInput.number(fields[i].text, positive: i == 0) != null
                      ? null : 'Geçerli sayı girin',
                ),
              ),
              const SizedBox(height: 12),
            ],
            if (input == null && fields.every((field) => field.text.isNotEmpty &&
                PortionInput.number(field.text) != null))
              const Text('Porsiyon pozitif olmalı ve sonuç sayı sınırını aşmamalı.'),
            const SizedBox(height: 6),
            FilledButton.icon(
              onPressed: result == null ? null : () => Navigator.pop(context, result),
              icon: const Icon(Icons.playlist_add),
              label: const Text('Öğüne aktar'),
            ),
            const SizedBox(height: 8),
            const Text('Aktarım öğün düzenleyicisini açar. Kaydetmeden günlük kayıtlar değişmez.'),
          ],
        ),
      ),
    );
  }
}
