import '../../../data/services/exporter.dart';

class CustomOutLineButton extends StatelessWidget {
  const CustomOutLineButton({super.key, this.onPressed, required this.title,  this.radius=100, this.textStyle});
final VoidCallback? onPressed;
final String title;
final double radius;
final TextStyle? textStyle;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: TSizes.buttonHeight,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.all(Radius.circular(radius),),
            ),
            side: BorderSide(color: TColors.primary)
        ),
        child: Text(
          title,
          style: textStyle??Theme.of(context).textTheme.titleSmall!.copyWith(
              color: TColors.primary,
              fontWeight: FontWeight.w600
          ),
        ),
      ),
    );
  }
}
