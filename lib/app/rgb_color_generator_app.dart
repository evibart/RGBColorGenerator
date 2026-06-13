import 'package:flutter/material.dart';
import 'package:rgbcolorgenerator/features/color_generator/color_generator_screen.dart';

/// Root widget for the RGB color generator application.
class RgbColorGeneratorApp extends StatelessWidget {
  /// Creates the application widget.
  const RgbColorGeneratorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: ColorGeneratorScreen(),
    );
  }
}
