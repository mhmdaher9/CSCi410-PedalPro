import 'package:flutter/material.dart';
import 'ftp_calculator.dart';
import 'climb_calculator.dart';
import 'gear_calculator.dart';
import 'ride_calculator.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final TextStyle titleText = const TextStyle(fontSize: 22.0);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: const Text('PEDALPRO')
      ),
      body: Center(
        child: ListView(shrinkWrap: true, children: [
          const SizedBox(height: 20.0),
          ExpansionTile(
            leading: const SizedBox(width: 24.0),
            title: Center(child: Text('FTP & Power Zones', style: titleText)),
            maintainState: true,
            children: const [
              SizedBox(width: double.infinity, child: FtpCalculator()),
              SizedBox(height: 20.0)
            ],
          ),
          ExpansionTile(
            leading: const SizedBox(width: 24.0),
            title: Center(child: Text('Climb Calculator', style: titleText)),
            maintainState: true,
            children: const [
              SizedBox(width: double.infinity, child: ClimbCalculator()),
              SizedBox(height: 20.0)
            ],
          ),
          ExpansionTile(
            leading: const SizedBox(width: 24.0),
            title: Center(child: Text('Gear Ratio', style: titleText)),
            maintainState: true,
            children: const [
              SizedBox(width: double.infinity, child: GearCalculator()),
              SizedBox(height: 20.0)
            ],
          ),
          ExpansionTile(
            leading: const SizedBox(width: 24.0),
            title: Center(child: Text('Ride Statistics', style: titleText)),
            maintainState: true,
            children: const [
              SizedBox(width: double.infinity, child: RideCalculator()),
              SizedBox(height: 20.0)
            ],
          ),
        ]),
      ),
    );
  }
}