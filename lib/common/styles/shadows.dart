import 'package:flutter/material.dart';

import '../../utils/constants/colors.dart';

class TShadowStyle {
  static final verticalProductShadow = BoxShadow(
    color:TColors.black.withAlpha((0.2 * 255).round()),
    blurRadius: 10,
    spreadRadius: 5,
    offset: const Offset(0, 2),
  );

  static final horizontalProductShadow = BoxShadow(
    color: TColors.darkGrey.withAlpha((0.1 * 255).round()),
    blurRadius: 10,
    spreadRadius: 5,
    offset: const Offset(0, 0),
  );

  static final containerShadow = BoxShadow(
    color: Colors.black.withAlpha((0.1 * 255).round()),
    spreadRadius: 0,
    blurRadius: 4,
    offset: const Offset(0, 4),
  );
  static final containerShadow2 = BoxShadow(
    color: TColors.lightGrey,
    spreadRadius: 0,
    blurRadius: 5,
    offset: const Offset(0, 0),
  );
  static final spearShadow = BoxShadow(
    color: Colors.black.withAlpha((0.1 * 255).round()),
    spreadRadius: 0,
    blurRadius: 10,
    offset: const Offset(0, 0),
  );
  static final hexagonShadow = BoxShadow(
    color: TColors.lightGrey,
    spreadRadius: 0,
    blurRadius: 10,
    offset: const Offset(0, 0),
  );
}
