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

  int watts = 260;
  int weight = 70;
  int elevation = 600;
  int time = 40;
  int chainring = 50;
  int cassette = 17;
  int distance = 40;
  int duration = 90;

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
            children: [
              SizedBox(width: double.infinity, child: FtpCalculator(watts, weight,
                      (value) { setState(() { watts = value; }); },
                      (value) { setState(() { weight = value; }); })),
              const SizedBox(height: 20.0)
            ],
          ),
          ExpansionTile(
            leading: const SizedBox(width: 24.0),
            title: Center(child: Text('Climb Calculator', style: titleText)),
            maintainState: true,
            children: [
              SizedBox(width: double.infinity /* double.infinity  tells a widget to expand horizontally as wide as its parent widget allows.*/
                  , child: ClimbCalculator(elevation, time,
                      (value) { setState(() { elevation = value; }); },
                      (value) { setState(() { time = value; }); })),
              const SizedBox(height: 20.0)
            ],
          ),
          ExpansionTile(
            leading: const SizedBox(width: 24.0),
            title: Center(child: Text('Gear Ratio', style: titleText)),
            maintainState: true,
            children: [
              SizedBox(width: double.infinity, child: GearCalculator(chainring, cassette,
                      (value) { setState(() { chainring = value; }); },
                      (value) { setState(() { cassette = value; }); })),
              const SizedBox(height: 20.0)
            ],
          ),
          ExpansionTile(
            leading: const SizedBox(width: 24.0),
            title: Center(child: Text('Ride Statistics', style: titleText)),
            maintainState: true,
            children: [
              SizedBox(width: double.infinity, child: RideCalculator(distance, duration,
                      (value) { setState(() { distance = value; }); },
                      (value) { setState(() { duration = value; }); })),
              const SizedBox(height: 20.0)
            ],
          ),
        ]),
      ),
    );
  }
}