import 'dart:math';

import 'package:flutter/material.dart';

/// Threshold below which an sRGB channel is linearized differently.
const double kSrgbLinearizationThreshold = 0.03928;

/// Divisor used for the low-end sRGB linearization formula.
const double kSrgbLinearDivisor = 12.92;

/// Offset used in the standard sRGB transfer function.
const double kSrgbOffset = 0.055;

/// Scale used in the standard sRGB transfer function.
const double kSrgbScale = 1.055;

/// Gamma exponent used in the standard sRGB transfer function.
const double kSrgbGamma = 2.4;

/// Relative luminance weight for the red channel.
const double kRedLuminanceWeight = 0.2126;

/// Relative luminance weight for the green channel.
const double kGreenLuminanceWeight = 0.7152;

/// Relative luminance weight for the blue channel.
const double kBlueLuminanceWeight = 0.0722;

/// Luminance threshold used to choose between light and dark text.
const double kLuminanceThreshold = 0.5;

/// Resolves a readable text color for a given background color.
class ContrastColorResolver {
  /// Returns [Colors.black] for light backgrounds and [Colors.white] for dark
  /// ones.
  Color resolveTextColor(Color backgroundColor) {
    final double luminance = _relativeLuminance(backgroundColor);

    return luminance > kLuminanceThreshold ? Colors.black : Colors.white;
  }

  double _relativeLuminance(Color color) {
    final double red = _linearizeChannel(color.r);
    final double green = _linearizeChannel(color.g);
    final double blue = _linearizeChannel(color.b);

    return (kRedLuminanceWeight * red) +
        (kGreenLuminanceWeight * green) +
        (kBlueLuminanceWeight * blue);
  }

  double _linearizeChannel(double normalizedChannel) {
    if (normalizedChannel <= kSrgbLinearizationThreshold) {
      return normalizedChannel / kSrgbLinearDivisor;
    }

    return pow(
      (normalizedChannel + kSrgbOffset) / kSrgbScale,
      kSrgbGamma,
    ).toDouble();
  }
}
