import 'package:alama/common/widgets/custom_shapes/curved_edges/curved_edges1.dart';
import 'package:alama/common/widgets/custom_shapes/curved_edges/curved_edges2.dart';
import '../../../../data/services/exporter.dart';
import '../../../../utils/constants/icons_strings.dart';
import '../curved_edges/curved_edges_widget.dart';

class OnBoardingBackgroundContainer extends StatelessWidget {
  const OnBoardingBackgroundContainer({
    super.key,
    this.child,
    this.radius = 0,
    this.height,
  });

  final Widget? child;
  final double radius;
  final double? height;

  static const double _starSizeFactor = 0.15;
  static const double _starOpacity = 0.3;
  @override
  Widget build(BuildContext context) {
    final double containerHeight = height ?? (TDeviceUtils.getScreenHeight() * 0.68);
    final screenHeight = TDeviceUtils.getScreenHeight();
    final screenWidth = TDeviceUtils.getScreenWidth(context);
    return Stack(
      children: [


        // Back layer (slightly offset for depth effect)
        ClipPath(
          clipper: TCustomCurvedEdges2(),
          child: Container(
            height: containerHeight,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Color(0xFFEAB15B),
              boxShadow: [TShadowStyle.spearShadow],
              borderRadius: BorderRadius.circular(radius),
            ),
          ),
        ),
        ClipPath(
          clipper: TCustomCurvedEdges1(),
          child: Container(
            height: containerHeight,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Color(0xFFF7D998),
              boxShadow: [TShadowStyle.spearShadow],
              borderRadius: BorderRadius.circular(radius),
            ),
          ),
        ),


        // Front layer with actual content
        TCurvedEdgeWidget(
          child: Container(
            height: containerHeight,
            width: double.infinity,
            decoration: BoxDecoration(
              color: TColors.white,
              boxShadow: [TShadowStyle.spearShadow],
              borderRadius: BorderRadius.circular(radius),
            ),
            child: child,
          ),
        ),
        // Positioned star elements
        for (int i = 0; i < _starOffsets(screenWidth, screenHeight).length; i++)
          _buildStar(screenWidth, screenHeight, i),
      ],
    );

  }
  Widget _buildStar(double screenWidth, double screenHeight, int index) {
    final offsets = _starOffsets(screenWidth, screenHeight);

    if (index >= offsets.length) return const SizedBox.shrink(); // Safety

    final Offset offset = offsets[index];

    return Positioned(
      top: offset.dy,
      left: offset.dx,
      child: Opacity(
        opacity: _starOpacity,
        child: SvgPicture.asset(
          TIcons.starShape,
          height: screenHeight * _starSizeFactor,
        ),
      ),
    );
  }

  List<Offset> _starOffsets(double screenWidth, double screenHeight) {
    return [
      Offset(screenWidth * 0.02, screenHeight * 0.08),
      Offset(screenWidth * 0.68, screenHeight * 0.05),
      Offset(screenWidth * 0.35, screenHeight * -0.08),
      Offset(screenWidth * 0.35, screenHeight * 0.85),
      Offset(screenWidth * 0.75, screenHeight * 0.88),
      Offset(screenWidth * -0.1, screenHeight * 0.88),
    ];
  }
}
