import 'dart:math';

import 'package:flutter/material.dart';

/// Upper bound for random RGB channel generation.
const int kRgbChannelCount = 256;

/// Minimum value for an RGB channel.
const int kMinRgbChannelValue = 0;

/// Maximum value for an RGB channel.
const int kMaxRgbChannelValue = 255;

/// Alpha value for fully opaque colors.
const int kOpaqueAlpha = 255;

/// Generates random RGB colors using Dart's [Random].
class RgbColorGenerator {
  final Random _random;

  /// Creates a generator that uses [random] or a default [Random] instance.
  RgbColorGenerator({Random? random}) : _random = random ?? Random();

  /// Returns a random opaque color with RGB channels in the 0-255 range.
  Color generateColor() {
    final int red = _random.nextInt(kRgbChannelCount);
    final int green = _random.nextInt(kRgbChannelCount);
    final int blue = _random.nextInt(kRgbChannelCount);

    return Color.fromARGB(kOpaqueAlpha, red, green, blue);
  }
}
