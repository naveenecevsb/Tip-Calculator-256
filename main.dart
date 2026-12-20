import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() => runApp(const TipApp());

class TipApp extends StatelessWidget {
  const TipApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tip Calculator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.indigo,
      ),
      home: const TipPage(),
    );
  }
}

class TipPage extends StatefulWidget {
  const TipPage({super.key});

  @override
  State<TipPage> createState() => _TipPageState();
}

class _TipPageState extends State<TipPage> {
  double bill = 0;
  double tipPercent = 10;
  int people = 1;

  // Calculations live in getters so they always stay in sync with state.
  double get tip => bill * tipPercent / 100;
  double get total => bill + tip;
  double get tipPerPerson => tip / (people < 1 ? 1 : people); // never divide by 0
  double get perPerson => total / (people < 1 ? 1 : people);

  void _onBillChanged(String value) {
    // tryParse returns null for bad input, so the app never crashes.
    setState(() => bill = double.tryParse(value) ?? 0);
  }

  void _changePeople(int delta) {
    setState(() {
      final next = people + delta;
      if (next >= 1) people = next; // people never goes below 1
    });
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Tip Calculator')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Bill input
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: TextField(
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  inputFormatters: [
                    // allow digits and a single decimal point only
                    FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*')),
                  ],
                  decoration: const InputDecoration(
                    labelText: 'Bill amount',
                    prefixText: '₹ ',
                    border: OutlineInputBorder(),
                  ),
                  onChanged: _onBillChanged,
                ),
              ),
            ),

            // Tip slider
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Tip: ${tipPercent.round()}%',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    Slider(
                      value: tipPercent,
                      min: 0,
                      max: 30,
                      divisions: 30,
                      label: '${tipPercent.round()}%',
                      onChanged: (v) => setState(() => tipPercent = v),
                    ),
                  ],
                ),
              ),
            ),

            // People counter
            Card(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Row(
                  children: [
                    Text('Split between',
                        style: Theme.of(context).textTheme.titleMedium),
                    const Spacer(),
                    IconButton.filledTonal(
                      tooltip: 'Fewer people',
                      icon: const Icon(Icons.remove),
                      onPressed: people > 1 ? () => _changePeople(-1) : null,
                    ),
                    SizedBox(
                      width: 48,
                      child: Text(
                        '$people',
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                    ),
                    IconButton.filledTonal(
                      tooltip: 'More people',
                      icon: const Icon(Icons.add),
                      onPressed: () => _changePeople(1),
                    ),
                  ],
                ),
              ),
            ),

            // Results
            Card(
              color: scheme.primaryContainer,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _ResultRow(label: 'Tip', value: tip),
                    _ResultRow(label: 'Total', value: total),
                    _ResultRow(label: 'Tip per person', value: tipPerPerson),
                    const Divider(height: 24),
                    Text('Total per person',
                        style: Theme.of(context).textTheme.titleMedium),
                    Text(
                      '₹ ${perPerson.toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ResultRow extends StatelessWidget {
  const _ResultRow({required this.label, required this.value});

  final String label;
  final double value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: Theme.of(context).textTheme.bodyLarge),
          Text('₹ ${value.toStringAsFixed(2)}',
              style: Theme.of(context).textTheme.bodyLarge),
        ],
      ),
    );
  }
}
