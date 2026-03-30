

import 'package:flutter/material.dart';

class CustomTheme extends ThemeExtension<CustomTheme> {
  final Color customColor1;
  final Color customColor2;

  CustomTheme({
    required this.customColor1,
    required this.customColor2,
  });

  @override
  CustomTheme copyWith({Color? customColor1, Color? customColor2}) {
    return CustomTheme(
      customColor1: customColor1 ?? this.customColor1,
      customColor2: customColor2 ?? this.customColor2,
    );
  }

  @override
  CustomTheme lerp(CustomTheme? other, double t) {
    if (other is! CustomTheme) return this;
    return CustomTheme(
      customColor1: Color.lerp(customColor1, other.customColor1, t)!,
      customColor2: Color.lerp(customColor2, other.customColor2, t)!,
    );
  }
}