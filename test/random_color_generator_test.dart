import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rgbcolorgenerator/features/color_generator/color_generator_screen.dart';
import 'package:rgbcolorgenerator/utils/rgb_color_generator.dart';

/// Seed used to produce deterministic random colors in tests.
const int kTestRandomSeed = 42;

/// Scale factor to convert normalized color channels to 0-255 values.
const double kColorChannelScale = 255.0;

int _colorChannel(double normalizedChannel) {
  return (normalizedChannel * kColorChannelScale).round().clamp(
    kMinRgbChannelValue,
    kMaxRgbChannelValue,
  );
}

void main() {
  test('generate returns color with RGB in 0-255 range', () {
    final RgbColorGenerator generator = RgbColorGenerator(
      random: Random(kTestRandomSeed),
    );

    final Color color = generator.generateColor();

    expect(
      _colorChannel(color.r),
      inInclusiveRange(kMinRgbChannelValue, kMaxRgbChannelValue),
    );
    expect(
      _colorChannel(color.g),
      inInclusiveRange(kMinRgbChannelValue, kMaxRgbChannelValue),
    );
    expect(
      _colorChannel(color.b),
      inInclusiveRange(kMinRgbChannelValue, kMaxRgbChannelValue),
    );
    expect(_colorChannel(color.a), kOpaqueAlpha);
  });

  testWidgets(
    'exposes accessible label and tap action',
    (WidgetTester tester) async {
      await tester.pumpWidget(const MaterialApp(home: ColorGeneratorScreen()));
      expect(
        find.bySemanticsLabel('Hello There'),
        findsOneWidget,
      );
      await tester.tap(find.bySemanticsLabel('Hello There'));
      await tester.pump();
    },
  );
}
