import 'package:flutter/material.dart';

import '../services/ffi_service.dart';

class ControlPad extends StatelessWidget {
  final FFIService robot;

  const ControlPad({
    super.key,
    required this.robot,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ElevatedButton(
          onPressed: robot.moveForward,
          child: const Text("↑ Forward"),
        ),
        Row(
          mainAxisAlignment:
              MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: robot.turnLeft,
              child: const Text("← Left"),
            ),
            const SizedBox(width: 20),
            ElevatedButton(
              onPressed: robot.turnRight,
              child: const Text("Right →"),
            ),
          ],
        ),
        ElevatedButton(
          onPressed: robot.moveBackward,
          child: const Text("↓ Backward"),
        ),
        const SizedBox(height: 15),
        ElevatedButton(
          onPressed: robot.stopRobot,
          child: const Text("STOP"),
        ),
      ],
    );
  }
}
