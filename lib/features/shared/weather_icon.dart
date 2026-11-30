import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import '../../core/utils/weather_code.dart';

/// Ilustrasi cuaca berdasarkan kondisi.
class WeatherIcon extends StatelessWidget {
  final Condition condition;
  final double size;

  const WeatherIcon({super.key, required this.condition, this.size = 40});

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(assetOf(condition), width: size, height: size);
  }
}
