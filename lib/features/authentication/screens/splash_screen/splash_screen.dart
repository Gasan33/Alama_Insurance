import 'package:alama/utils/constants/icons_strings.dart';
import 'package:alama/common/widgets/custom_shapes/containers/circular_container.dart';
import '../../../../data/services/exporter.dart';


class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});


  static const List<String> _circleColors = ["FABD61", "FBDC9A", "FCE9BD", "FDF4DE", "FFFFFF"];
  static const List<double> _circleScales = [0.8, 0.65, 0.5, 0.35, 0.24];
  static const double _starSizeFactor = 0.15;
  static const double _starOpacity = 0.3;

  @override
  Widget build(BuildContext context) {
    final screenHeight = TDeviceUtils.getScreenHeight();
    final screenWidth = TDeviceUtils.getScreenWidth(context);

    return Scaffold(
      backgroundColor: TColors.primary,
      body: Stack(
        children: [
          // Positioned star elements
          for (int i = 0; i < _starOffsets(screenWidth, screenHeight).length; i++)
            _buildStar(screenWidth, screenHeight, i),

          // Centered circular background shapes
          Center(
            child: OverflowBox(
              maxWidth: double.infinity,
              maxHeight: double.infinity,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  for (int i = 0; i < _circleColors.length; i++)
                    _buildCircle(_circleScales[i], int.parse("0xFF${_circleColors[i]}")),
                ],
              ),
            ),
          ),

          // Centered App Logo
          Center(
            child: Image.asset(
              TImage.appLogo,
              height: screenHeight * 0.13,
            ),
          ),
        ],
      ),
    );
  }

  /// Builds a single circular shape
  Widget _buildCircle(double scaleFactor, int color) {
    final double size = TDeviceUtils.getScreenHeight() * scaleFactor;
    return TCircularContainer(
      radius: 1000,
      height: size,
      width: size,
      backgroundColor: Color(color),
      shadow: TShadowStyle.spearShadow,
    );
  }

  /// Builds a single positioned star shape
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
