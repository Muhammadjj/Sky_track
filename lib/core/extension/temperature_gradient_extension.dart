part of 'extension.dart';

extension TemperatureGradientExtension on num {
  LinearGradient getTemperatureGradient() {
    if (this <= 10) {
      return const LinearGradient(
        colors: [Color(0xFF00C6FF), Color(0xFF0072FF)], //* Light Blue to Blue
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      );
    } else if (this <= 20) {
      return const LinearGradient(
        colors: [
          Color(0xFF7F7FD5),
          Color(0xFF86A8E7),
          Color(0xFF91EAE4),
        ], //* Purple to Light Blue
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      );
    } else if (this <= 30) {
      return const LinearGradient(
        colors: [Color(0xFFFFA17F), Color(0xFFFF5F6D)], //* Orange to Red
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      );
    } else {
      return const LinearGradient(
        colors: [Color(0xFFFF512F), Color(0xFFDD2476)], //* Red to Deep Pink
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      );
    }
  }
}
