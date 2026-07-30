import 'dart:ffi';
import 'dart:io';

typedef VoidNative = Void Function();
typedef VoidDart = void Function();

typedef FloatNative = Float Function();
typedef FloatDart = double Function();

class FFIService {
  late DynamicLibrary library;

  FFIService() {
    if (Platform.isLinux) {
      final path =
          "${Directory.current.path}/linux/native/librobot.so";

      print("Loading native library:");
      print(path);

      library = DynamicLibrary.open(path);
    } else if (Platform.isWindows) {
      library = DynamicLibrary.open("robot.dll");
    } else {
      throw UnsupportedError(
        "Platform not supported",
      );
    }
  }

  void moveForward() {
    final fn = library
        .lookup<NativeFunction<VoidNative>>("move_forward")
        .asFunction<VoidDart>();

    fn();
  }

  void moveBackward() {
    final fn = library
        .lookup<NativeFunction<VoidNative>>("move_backward")
        .asFunction<VoidDart>();

    fn();
  }

  void turnLeft() {
    final fn = library
        .lookup<NativeFunction<VoidNative>>("turn_left")
        .asFunction<VoidDart>();

    fn();
  }

  void turnRight() {
    final fn = library
        .lookup<NativeFunction<VoidNative>>("turn_right")
        .asFunction<VoidDart>();

    fn();
  }

  void stopRobot() {
    final fn = library
        .lookup<NativeFunction<VoidNative>>("stop_robot")
        .asFunction<VoidDart>();

    fn();
  }

  double getTemperature() {
    final fn = library
        .lookup<NativeFunction<FloatNative>>(
          "get_temperature",
        )
        .asFunction<FloatDart>();

    return fn();
  }

  double getDistance() {
    final fn = library
        .lookup<NativeFunction<FloatNative>>(
          "get_distance",
        )
        .asFunction<FloatDart>();

    return fn();
  }

  double getBattery() {
    final fn = library
        .lookup<NativeFunction<FloatNative>>(
          "get_battery",
        )
        .asFunction<FloatDart>();

    return fn();
  }
}
