import 'package:flutter_polygon/flutter_polygon.dart';

import '../../../../data/services/exporter.dart';

class QuickActionButton extends StatelessWidget {
  final String label;
  final String icon;
  final VoidCallback? onTap;

  const QuickActionButton({
    super.key,
    required this.label,
    required this.icon,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final size = TDeviceUtils.getScreenWidth(context) * 0.28;

    return GestureDetector(
      onTap: onTap ?? () {},
      child: Column(
        children: [
          Container(
            width: size,
            height: size,
            decoration: ShapeDecoration(
              color: Colors.white,
              shadows: [TShadowStyle.hexagonShadow],
              shape: PolygonBorder(
                sides: 6,
                borderRadius: 16.0,
              ),
            ),
            child: Center(
              child: SvgPicture.asset(icon, width: 30, height: 30),
            ),
          ),
          const SizedBox(height: TSizes.sm),
          Text(label, style: Theme.of(context).textTheme.labelMedium),
        ],
      ),
    );
  }
}
