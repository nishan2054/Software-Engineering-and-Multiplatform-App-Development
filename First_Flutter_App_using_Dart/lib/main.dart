import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Measures Converter',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const ConverterPage(),
    );
  }
}

class ConverterPage extends StatefulWidget {
  const ConverterPage({super.key});

  @override
  State<ConverterPage> createState() => _ConverterPageState();
}

class _ConverterPageState extends State<ConverterPage> {
  final TextEditingController _controller = TextEditingController();

  String fromUnit = 'meters';
  String toUnit = 'feet';
  String result = '';

  void convert() {
    double value = double.tryParse(_controller.text) ?? 0;

    double converted = value * 3.28084;

    setState(() {
      result =
          '${value.toStringAsFixed(1)} meters are ${converted.toStringAsFixed(3)} feet';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
      backgroundColor: Colors.blue,
      title: const Text(
        'Measures Converter',
        style: TextStyle(color: Colors.white),
      ),
      centerTitle: true,
    ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Text('Value', style: TextStyle(fontSize: 18)),
            TextField(
              controller: _controller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                hintText: '100',
                border: UnderlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            const Text('From', style: TextStyle(fontSize: 18)),
            DropdownButton<String>(
              value: fromUnit,
              items: const [
                DropdownMenuItem(value: 'meters', child: Text('meters')),
              ],
              onChanged: (value) {
                setState(() {
                  fromUnit = value!;
                });
              },
            ),

            const SizedBox(height: 20),

            const Text('To', style: TextStyle(fontSize: 18)),
            DropdownButton<String>(
              value: toUnit,
              items: const [
                DropdownMenuItem(value: 'feet', child: Text('feet')),
              ],
              onChanged: (value) {
                setState(() {
                  toUnit = value!;
                });
              },
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              onPressed: convert,
              child: const Text('Convert'),
            ),

            const SizedBox(height: 20),

            Text(
              result,
              style: const TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
