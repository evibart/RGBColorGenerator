import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rgbcolorgenerator/utils/contrast_color_resolver.dart';

void main() {
  final ContrastColorResolver resolver = ContrastColorResolver();

  test('returns black text for light backgrounds', () {
    expect(resolver.resolveTextColor(Colors.white), Colors.black);
    expect(resolver.resolveTextColor(Colors.yellow), Colors.black);
  });

  test('returns white text for dark backgrounds', () {
    expect(resolver.resolveTextColor(Colors.black), Colors.white);
    expect(resolver.resolveTextColor(Colors.blue.shade900), Colors.white);
  });
}
