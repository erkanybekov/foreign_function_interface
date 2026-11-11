import 'package:flutter/material.dart';
import 'package:foreign_function_interface/main.dart';

class MockRate {
  const MockRate({
    required this.code,
    required this.flag,
    required this.name,
    required this.rate,
    required this.change,
  });
  final String code;
  final String flag;
  final String name;
  final double rate;
  final double change;
}

const mockRates = [
  MockRate(code: 'USD', flag: '🇺🇸', name: 'Доллар США', rate: 87.45, change: 0.12),
  MockRate(code: 'EUR', flag: '🇪🇺', name: 'Евро', rate: 101.30, change: -0.40),
  MockRate(code: 'RUB', flag: '🇷🇺', name: 'Российский рубль', rate: 1.08, change: 0.01),
  MockRate(code: 'KZT', flag: '🇰🇿', name: 'Казахстанский тенге', rate: 0.17, change: 0.0),
  MockRate(code: 'CNY', flag: '🇨🇳', name: 'Китайский юань', rate: 12.05, change: -0.03),
];

class CurrencyRow extends StatelessWidget {
  const CurrencyRow({super.key, required this.rate, required this.multiplier});
  final MockRate rate;
  final int multiplier;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.black12),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("${rate.flag} ${rate.code}", style: Theme.of(context).textTheme.titleMedium),
                Text(
                  rate.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
          Row(
            mainAxisSize: MainAxisSize.min, // ← занять ровно по размеру детей
            children: [
              Text((rate.rate * multiplier).toStringAsFixed(2)),
              const SizedBox(width: 4),
              switch (rate.change) {
                > 0 => const Text('▲', style: TextStyle(color: Colors.green)),
                < 0 => const Text('▼', style: TextStyle(color: Colors.red)),
                _ => const SizedBox.shrink(),
              },
            ],
          ),
        ],
      ),
    );
  }
}

class RateScreen extends StatefulWidget {
  const RateScreen({super.key});

  @override
  State<RateScreen> createState() => _RateScreenState();
}

class _RateScreenState extends State<RateScreen> {
  bool per100 = true;
  final manyRates = List.generate(30, (i) => mockRates[i % mockRates.length]);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          margin: const EdgeInsets.all(16),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primaryContainer,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Нацбанк КР'),
              Text('87.45 сом за 1 USD', style: Theme.of(context).textTheme.headlineMedium),
              const UpdatedLabel(prefix: "Updated since:"),
              SizedBox(height: 8),
              // for (final r in manyRates) CurrencyRow(rate: r, multiplier: per100 ? 100 : 1)
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: manyRates.length,
            itemBuilder: (context, index) {
              return CurrencyRow(rate: manyRates[index], multiplier: per100 ? 100 : 1);
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: () {
                setState(() {
                  per100 = !per100;
                });
              },
              child: Text(per100 ? 'Показать за 1' : 'Показать за 100'),
            ),
          ),
        ),
      ],
    );
  }
}
