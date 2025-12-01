import 'package:flutter/material.dart';

void main() => runApp(const TempConverterApp());

class TempConverterApp extends StatelessWidget {
  const TempConverterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Convertor Temperatură',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const ConverterPage(),
    );
  }
}

enum Unit { celsius, fahrenheit, kelvin }

class ConverterPage extends StatefulWidget {
  const ConverterPage({super.key});

  @override
  State<ConverterPage> createState() => _ConverterPageState();
}

class _ConverterPageState extends State<ConverterPage> {
  final TextEditingController _controller = TextEditingController();
  Unit _fromUnit = Unit.celsius;
  Unit _toUnit = Unit.fahrenheit;
  String _result = '';

  double _convertTemperature(double value, Unit from, Unit to) {
    // Convertim mai întâi la Celsius ca unitate intermediară
    double celsius;
    switch (from) {
      case Unit.celsius:
        celsius = value;
        break;
      case Unit.fahrenheit:
        celsius = (value - 32) * 5 / 9;
        break;
      case Unit.kelvin:
        celsius = value - 273.15;
        break;
    }

    // Convertim din Celsius la unitatea țintă
    switch (to) {
      case Unit.celsius:
        return celsius;
      case Unit.fahrenheit:
        return celsius * 9 / 5 + 32;
      case Unit.kelvin:
        return celsius + 273.15;
    }
  }

  void _doConversion() {
    final input = double.tryParse(_controller.text);
    if (input == null) {
      setState(() => _result = 'Introduceți o valoare validă');
      return;
    }
    final converted = _convertTemperature(input, _fromUnit, _toUnit);
    setState(() {
      _result =
      '${converted.toStringAsFixed(2)} ${_labelForUnit(_toUnit)}';
    });
  }

  String _labelForUnit(Unit u) {
    switch (u) {
      case Unit.celsius:
        return '°C';
      case Unit.fahrenheit:
        return '°F';
      case Unit.kelvin:
        return 'K';
    }
  }

  Widget _unitSelector(String title, Unit groupValue, void Function(Unit?) onChanged) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        Row(
          children: Unit.values.map((u) {
            return Expanded(
              child: RadioListTile<Unit>(
                title: Text(_labelForUnit(u)),
                value: u,
                groupValue: groupValue,
                onChanged: onChanged,
                dense: true,
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Convertor Temperatură')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextField(
                controller: _controller,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Introduceți temperatura',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 20),
              _unitSelector('De la:', _fromUnit, (v) => setState(() => _fromUnit = v!)),
              const SizedBox(height: 10),
              _unitSelector('La:', _toUnit, (v) => setState(() => _toUnit = v!)),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _doConversion,
                child: const Text('Convertește'),
              ),
              const SizedBox(height: 20),
              Text(
                _result,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
