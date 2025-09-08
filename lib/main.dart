import 'package:flutter/material.dart';

void main() => runApp(const MeasuresConverterApp());

class MeasuresConverterApp extends StatelessWidget {
  const MeasuresConverterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Measures Converter',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: false,
      ),
      home: const ConverterPage(),
    );
  }
}

/// Supported categories and units. Each unit maps to its factor to the base unit.
/// For length the base is meter; for weight the base is gram.
const Map<String, Map<String, double>> kUnitFactors = {
  'Length': {
    'meters': 1.0,
    'kilometers': 1000.0,
    'centimeters': 0.01,
    'millimeters': 0.001,
    'inches': 0.0254,
    'feet': 0.3048,
    'yards': 0.9144,
    'miles': 1609.344,
  },
  'Weight': {
    'grams': 1.0,
    'kilograms': 1000.0,
    'milligrams': 0.001,
    'ounces': 28.349523125,
    'pounds': 453.59237,
    'stones': 6350.29318,
  },
};

class ConverterPage extends StatefulWidget {
  const ConverterPage({super.key});

  @override
  State<ConverterPage> createState() => _ConverterPageState();
}

class _ConverterPageState extends State<ConverterPage> {
  final TextEditingController _valueCtrl = TextEditingController(text: '100');
  String _category = 'Length';
  String _fromUnit = 'meters';
  String _toUnit = 'feet';
  String _result = '';

  List<String> get _units => kUnitFactors[_category]!.keys.toList();

  @override
  void initState() {
    super.initState();
    _recalculate();
  }

  /// Converts the input value from [_fromUnit] to [_toUnit] within [_category].
  void _recalculate() {
    final raw = double.tryParse(_valueCtrl.text.trim());
    if (raw == null) {
      setState(() => _result = 'Enter a valid number.');
      return;
    }
    final factors = kUnitFactors[_category]!;
    final fromFactor = factors[_fromUnit]!;
    final toFactor = factors[_toUnit]!;
    final baseValue = raw * fromFactor;
    final converted = baseValue / toFactor;

    setState(() {
      _result =
          '${raw.toStringAsFixed(1)} $_fromUnit are ${converted.toStringAsFixed(3)} $_toUnit';
    });
  }

  void _onCategoryChanged(String? value) {
    if (value == null) return;
    final oldFrom = _fromUnit;
    setState(() {
      _category = value;
      final list = kUnitFactors[_category]!.keys.toList();
      _fromUnit = list.first;
      _toUnit = list.length > 1 ? list[1] : list.first;
      if (kUnitFactors[_category]!.containsKey(oldFrom)) {
        _fromUnit = oldFrom;
      }
    });
    _recalculate();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Measures Converter')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SectionTitle('Value'),
            TextField(
              controller: _valueCtrl,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                hintText: 'Enter value',
                border: UnderlineInputBorder(),
              ),
              onChanged: (_) => _recalculate(),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: _LabeledDropdown<String>(
                    label: 'Category',
                    value: _category,
                    items: kUnitFactors.keys.toList(),
                    onChanged: _onCategoryChanged,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _LabeledDropdown<String>(
                    label: 'From',
                    value: _fromUnit,
                    items: _units,
                    onChanged: (v) {
                      if (v == null) return;
                      setState(() => _fromUnit = v);
                      _recalculate();
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            _LabeledDropdown<String>(
              label: 'To',
              value: _toUnit,
              items: _units,
              onChanged: (v) {
                if (v == null) return;
                setState(() => _toUnit = v);
                _recalculate();
              },
            ),
            const SizedBox(height: 24),
            Center(
              child: ElevatedButton(
                onPressed: _recalculate,
                child: const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  child: Text('Convert', style: TextStyle(fontSize: 18)),
                ),
              ),
            ),
            const SizedBox(height: 24),
            Center(
              child: Text(
                _result,
                style: const TextStyle(fontSize: 20, color: Colors.black54),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _valueCtrl.dispose();
    super.dispose();
  }
}

class _LabeledDropdown<T> extends StatelessWidget {
  final String label;
  final T value;
  final List<T> items;
  final ValueChanged<T?> onChanged;
  const _LabeledDropdown({
    required this.label,
    required this.value,
    required this.items,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionTitle(label),
        DropdownButtonFormField<T>(
          value: value,
          isExpanded: true,
          items: items
              .map((e) => DropdownMenuItem<T>(value: e, child: Text('$e')))
              .toList(),
          onChanged: onChanged,
        ),
      ],
    );
  }
}

class SectionTitle extends StatelessWidget {
  final String text;
  const SectionTitle(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Text(
        text,
        style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
        textAlign: TextAlign.center,
      ),
    );
  }
}
