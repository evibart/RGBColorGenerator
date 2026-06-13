import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
import 'package:rgbcolorgenerator/utils/contrast_color_resolver.dart';
import 'package:rgbcolorgenerator/utils/rgb_color_generator.dart';

/// Font size for the greeting text.
const double kGreetingFontSize = 24;

/// Screen that displays a greeting and changes its background color on tap.
class ColorGeneratorScreen extends StatefulWidget {
  /// Creates the color generator screen.
  const ColorGeneratorScreen({super.key});

  @override
  State<ColorGeneratorScreen> createState() => _ColorGeneratorScreenState();
}

class _ColorGeneratorScreenState extends State<ColorGeneratorScreen> {
  final RgbColorGenerator _colorGenerator = RgbColorGenerator();
  final ContrastColorResolver _contrastColorResolver = ContrastColorResolver();
  Color _backgroundColor = Colors.white;

  void _changeBackgroundColor() {
    setState(() {
      _backgroundColor = _colorGenerator.generateColor();
    });
    SemanticsService.sendAnnouncement(
      View.of(context),
      'Background color changed',
      TextDirection.ltr,
    );
  }

  @override
  Widget build(BuildContext context) {
    final Color textColor = _contrastColorResolver.resolveTextColor(
      _backgroundColor,
    );

    return Semantics(
      label: 'Hello There',
      hint: 'Tap to change the background color',
      button: true,
      onTap: _changeBackgroundColor,
      child: ExcludeSemantics(
        child: GestureDetector(
          onTap: _changeBackgroundColor,
          behavior: HitTestBehavior.opaque,
          child: Scaffold(
            backgroundColor: _backgroundColor,
            body: Center(
              child: Text(
                'Hello There!!!',
                style: TextStyle(
                  fontSize: kGreetingFontSize,
                  fontWeight: FontWeight.w300,
                  color: textColor,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
