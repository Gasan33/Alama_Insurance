import 'package:alama/utils/constants/icons_strings.dart';
import '../../../../../common/widgets/icons/dotted_circle_border_icon.dart';
import '../../../../../data/services/exporter.dart';

class NotificationContainer extends StatelessWidget {
  const NotificationContainer({
    super.key,
    required this.title,
    required this.note,
    required this.time,
  });

  final String title, note, time;

  @override
  Widget build(BuildContext context) {
    final dark = THelperFunctions.isDarkMode(context);

    return TRoundedContainer(
      height: 88,
      shadow: TShadowStyle.containerShadow2,
      showBorder: false,
      padding: const EdgeInsets.symmetric(horizontal: TSizes.md),
      child: Row(
        children: [
          /// Notification Icon
          DottedCircleBorderIcon(
            padding: 0,
            icon: TIcons.notificationIcon,
            backgroundColor:
            dark ? TColors.blackContainer : TColors.secondary,
          ),
          const SizedBox(width: TSizes.md),

          /// Text Section
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// Title & Time
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    /// Title
                    Expanded(
                      child: Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context)
                            .textTheme
                            .labelLarge!
                            .copyWith(
                          color: dark
                              ? TColors.darkFontColor
                              : TColors.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),

                    /// Time
                    Text(
                      time,
                      style: Theme.of(context)
                          .textTheme
                          .labelSmall!
                          .copyWith(
                        color: TColors.grey,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: TSizes.sm),

                /// Note
                Text(
                  note,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context)
                      .textTheme
                      .labelSmall!
                      .copyWith(color: TColors.darkGrey),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
