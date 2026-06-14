import 'package:flutter/material.dart';

class ImcScreen extends StatefulWidget {
  const ImcScreen({super.key});

  @override
  State<ImcScreen> createState() => _ImcScreenState();
}

class _ImcScreenState extends State<ImcScreen> {
  final TextEditingController _poidsController = TextEditingController();
  final TextEditingController _tailleController = TextEditingController();
  String _result = '';
  String _category = '';
  Color _color = Colors.black;

  void _calculerIMC() {
    if (_poidsController.text.isEmpty || _tailleController.text.isEmpty) {
      setState(() {
        _result = 'Veuillez remplir tous les champs';
        _color = Colors.red;
      });
      return;
    }

    double poids = double.parse(_poidsController.text);
    double taille = double.parse(_tailleController.text) / 100;
    double imc = poids / (taille * taille);

    setState(() {
      _result = 'Votre IMC est: ${imc.toStringAsFixed(2)}';
      if (imc < 18.5) {
        _category = 'Maigreur';
        _color = Colors.blue;
      } else if (imc < 25) {
        _category = 'Normal';
        _color = Colors.green;
      } else if (imc < 30) {
        _category = 'Surpoids';
        _color = Colors.orange;
      } else if (imc < 40) {
        _category = 'Obésité Modérée';
        _color = Colors.deepOrange;
      } else {
        _category = 'Obésité Sévère';
        _color = Colors.red;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Calcul IMC'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Calculateur IMC',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 32),
            TextField(
              controller: _poidsController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Poids (kg)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _tailleController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Taille (cm)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _calculerIMC,
                child: const Text('Calculer'),
              ),
            ),
            const SizedBox(height: 24),
            if (_result.isNotEmpty)
              Column(
                children: [
                  Text(
                    _result,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: _color,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _category,
                    style: TextStyle(
                      fontSize: 18,
                      color: _color,
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}