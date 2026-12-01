/*
Gear calculator.
Inputs: chainring teeth (the front gear) and cassette teeth (the rear gear),
selected from dropdowns.
Output: the gear ratio.
 */
import 'package:flutter/material.dart';

List<int> chainringValues = [34, 36, 38, 39, 40, 42, 44, 46, 48, 50, 52, 53, 54, 56];
List<int> cassetteValues = [11, 12, 13, 14, 15, 17, 19, 21, 23, 25, 28, 32, 34];

class GearCalculator extends StatefulWidget {
  const GearCalculator({super.key});

  @override
  State<GearCalculator> createState() => _GearCalculatorState();
}

class _GearCalculatorState extends State<GearCalculator> {
  int chainring = 50;
  int cassette = 17;

  @override
  Widget build(BuildContext context) {
    double ratio = chainring / cassette;

    return Column(children: [
      const Text('Chainring (teeth)', style: TextStyle(fontSize: 18.0)),
      const SizedBox(height: 10.0),
      DropdownMenu(
          width: 210.0,
          initialSelection: chainring,
          onSelected: (value) {
            setState(() {
              chainring = value as int;
            });
          },
          dropdownMenuEntries: chainringValues.map<DropdownMenuEntry<int>>((int value) {
            return DropdownMenuEntry(value: value, label: '$value');
          }).toList()),
      const SizedBox(height: 10.0),
      const Text('Cassette (teeth)', style: TextStyle(fontSize: 18.0)),
      const SizedBox(height: 10.0),
      DropdownMenu(
          width: 210.0,
          initialSelection: cassette,
          onSelected: (value) {
            setState(() {
              cassette = value as int;
            });
          },
          dropdownMenuEntries: cassetteValues.map<DropdownMenuEntry<int>>((int value) {
            return DropdownMenuEntry(value: value, label: '$value');
          }).toList()),
      const SizedBox(height: 20.0),
      Text('Gear ratio: ${ratio.toStringAsFixed(2)}',
          style: const TextStyle(fontSize: 25.0, fontWeight: FontWeight.bold)),
    ]);
  }
}