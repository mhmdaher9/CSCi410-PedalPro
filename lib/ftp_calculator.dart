/*
FTP calculator.
Inputs: the average watts of a 20 minute test and the rider weight (kg),
selected from dropdowns.
Outputs: the FTP (95% of the 20 minute watts) and the training zone the
cyclist is in, based on his watts per kg.
 */
import 'package:flutter/material.dart';

List<int> wattsValues = [150, 160, 170, 180, 190, 200, 210, 220, 230, 240, 250,
  260, 270, 280, 290, 300, 310, 320, 330, 340, 350, 360, 370, 380, 390, 400];
List<int> weightValues = [50, 55, 60, 65, 70, 75, 80, 85, 90, 95, 100];

class FtpCalculator extends StatefulWidget {
  const FtpCalculator({super.key});

  @override
  State<FtpCalculator> createState() => _FtpCalculatorState();
}

class _FtpCalculatorState extends State<FtpCalculator> {
  int watts = 260;
  int weight = 70;

  @override
  Widget build(BuildContext context) {
    double ftp = watts * 0.95; // FTP is 95% of the 20 minute average watts
    double wattsPerKg = ftp / weight;

    int zone = 6;
    String zoneName = 'World-class';
    if (wattsPerKg < 2.0) {
      zone = 1;
      zoneName = 'Beginner';
    } else if (wattsPerKg < 3.0) {
      zone = 2;
      zoneName = 'Recreational';
    } else if (wattsPerKg < 4.0) {
      zone = 3;
      zoneName = 'Intermediate';
    } else if (wattsPerKg < 5.0) {
      zone = 4;
      zoneName = 'Advanced';
    } else if (wattsPerKg < 6.0) {
      zone = 5;
      zoneName = 'Elite';
    }

    return Column(children: [
      const Text('20 min power (watts)', style: TextStyle(fontSize: 18.0)),
      const SizedBox(height: 10.0),
      DropdownMenu(
          width: 210.0,
          initialSelection: watts,
          onSelected: (value) {
            setState(() {
              watts = value as int;
            });
          },
          dropdownMenuEntries: wattsValues.map<DropdownMenuEntry<int>>((int value) {
            return DropdownMenuEntry(value: value, label: '$value');
          }).toList()),
      const SizedBox(height: 10.0),
      const Text('Rider weight (kg)', style: TextStyle(fontSize: 18.0)),
      const SizedBox(height: 10.0),
      DropdownMenu(
          width: 210.0,
          initialSelection: weight,
          onSelected: (value) {
            setState(() {
              weight = value as int;
            });
          },
          dropdownMenuEntries: weightValues.map<DropdownMenuEntry<int>>((int value) {
            return DropdownMenuEntry(value: value, label: '$value');
          }).toList()),
      const SizedBox(height: 20.0),
      Text('Training zone $zone: $zoneName',
          style: const TextStyle(fontSize: 25.0, fontWeight: FontWeight.bold)),
      const SizedBox(height: 10.0),
      Text('FTP: ${ftp.toStringAsFixed(0)} W', style: const TextStyle(fontSize: 18.0)),
      Text('Power-to-weight: ${wattsPerKg.toStringAsFixed(2)} W/kg',
          style: const TextStyle(fontSize: 18.0)),
    ]);
  }
}