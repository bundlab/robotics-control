import 'package:flutter/material.dart';

import '../services/ffi_service.dart';
import '../widgets/control_pad.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() =>
      _DashboardScreenState();
}

class _DashboardScreenState
    extends State<DashboardScreen> {
  final robot = FFIService();

  double temperature = 0;
  double distance = 0;
  double battery = 0;

  void refreshData() {
    setState(() {
      temperature = robot.getTemperature();
      distance = robot.getDistance();
      battery = robot.getBattery();
    });
  }

  @override
  void initState() {
    super.initState();
    refreshData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Robotics Dashboard"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Card(
              child: ListTile(
                title: Text(
                  "Temperature: "
                  "${temperature.toStringAsFixed(1)} °C",
                ),
              ),
            ),
            Card(
              child: ListTile(
                title: Text(
                  "Distance: "
                  "${distance.toStringAsFixed(1)} cm",
                ),
              ),
            ),
            Card(
              child: ListTile(
                title: Text(
                  "Battery: "
                  "${battery.toStringAsFixed(1)} %",
                ),
              ),
            ),
            const SizedBox(height: 30),
            ControlPad(robot: robot),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: refreshData,
              child: const Text("Refresh Sensors"),
            )
          ],
        ),
      ),
    );
  }
}
