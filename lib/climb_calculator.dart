/*
Climb calculator.
Inputs: elevation gain (m) and ride time (min), selected from dropdowns.
Output: tells the cyclist if his climb performance is good or bad.
The performance is good when he climbs 800 metres or more in one hour.
 */
import 'package:flutter/material.dart';

List<int> elevationValues = [100, 200, 300, 400, 500, 600, 700, 800, 900, 1000,
  1100, 1200, 1300, 1400, 1500, 1600, 1700, 1800, 1900, 2000];
List<int> timeValues = [10, 20, 30, 40, 50, 60, 70, 80, 90, 100, 110, 120];

class ClimbCalculator extends StatefulWidget {
  const ClimbCalculator({super.key});

  @override
  State<ClimbCalculator> createState() => _ClimbCalculatorState();
}

class _ClimbCalculatorState extends State<ClimbCalculator> {
  int elevation = 600;
  int time = 40;

  @override
  Widget build(BuildContext context) {
    double metresPerHour = elevation / (time / 60);

    String performance = 'Bad';
    if (metresPerHour >= 800) {
      performance = 'Good';
    }

    return Column(children: [
      const Text('Elevation gain (m)', style: TextStyle(fontSize: 18.0)),
      const SizedBox(height: 10.0),
      DropdownMenu(
          width: 210.0,
          initialSelection: elevation,
          onSelected: (value) {
            setState(() {
              elevation = value as int;
            });
          },
          dropdownMenuEntries: elevationValues.map<DropdownMenuEntry<int>>((int value) {
            return DropdownMenuEntry(value: value, label: '$value');
          }).toList()),
      const SizedBox(height: 10.0),
      const Text('Ride time (min)', style: TextStyle(fontSize: 18.0)),
      const SizedBox(height: 10.0),
      DropdownMenu(
          width: 210.0,
          initialSelection: time,
          onSelected: (value) {
            setState(() {
              time = value as int;
            });
          },
          dropdownMenuEntries: timeValues.map<DropdownMenuEntry<int>>((int value) {
            return DropdownMenuEntry(value: value, label: '$value');
          }).toList()),
      const SizedBox(height: 20.0),
      Text('Climb performance: $performance',
          style: const TextStyle(fontSize: 25.0, fontWeight: FontWeight.bold)),
    ]);
  }
}