/*
Ride calculator.
Inputs: distance (km) and duration (min), selected from dropdowns.
Output: the average speed of the ride.
 */
import 'package:flutter/material.dart';

List<int> rideDistances = [10, 20, 30, 40, 50, 60, 70, 80, 90, 100, 120, 150, 200];
List<int> rideDurations = [30, 45, 60, 75, 90, 105, 120, 150, 180, 240, 300, 360];

class RideCalculator extends StatelessWidget {
  final int distance;
  final int duration;
  final Function onDistanceChanged;
  final Function onDurationChanged;

  const RideCalculator(this.distance, this.duration, this.onDistanceChanged, this.onDurationChanged, {super.key});

  @override
  Widget build(BuildContext context) {
    double averageSpeed = distance / (duration / 60);

    return Column(children: [
      const Text('Distance (km)', style: TextStyle(fontSize: 18.0)),
      const SizedBox(height: 10.0),
      DropdownMenu(
          width: 210.0,
          initialSelection: distance,
          onSelected: (value) {
            onDistanceChanged(value as int);
          },
          dropdownMenuEntries: rideDistances.map<DropdownMenuEntry<int>>((int value) {
            return DropdownMenuEntry(value: value, label: '$value');
          }).toList()),
      const SizedBox(height: 10.0),
      const Text('Duration (min)', style: TextStyle(fontSize: 18.0)),
      const SizedBox(height: 10.0),
      DropdownMenu(
          width: 210.0,
          initialSelection: duration,
          onSelected: (value) {
            onDurationChanged(value as int);
          },
          dropdownMenuEntries: rideDurations.map<DropdownMenuEntry<int>>((int value) {
            return DropdownMenuEntry(value: value, label: '$value');
          }).toList()),
      const SizedBox(height: 20.0),
      Text('Average speed: ${averageSpeed.toStringAsFixed(1)} km/h',
          style: const TextStyle(fontSize: 25.0, fontWeight: FontWeight.bold)),
    ]);
  }
}