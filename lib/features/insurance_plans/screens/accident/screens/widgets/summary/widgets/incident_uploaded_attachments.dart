import 'package:alama/utils/constants/icons_strings.dart';
import 'package:flutter/foundation.dart';
import '../../../../../../../../common/widgets/icons/circular_icon.dart';
import '../../../../../../../../common/widgets/layouts/grid_layout.dart';
import '../../../../../../../../data/services/exporter.dart';

class IncidentUploadedAttachments extends StatelessWidget {
  const IncidentUploadedAttachments({super.key, required this.images});

  final RxList images;

  @override
  Widget build(BuildContext context) {
    if (kDebugMode) {
      print(
        "=================================================index${images.length}, images ${images.isEmpty}");
    }
    return Column(
      children: [

        Obx(
          () => TGridLayout(
            itemCount:images.length,
            scrollPhysics: const NeverScrollableScrollPhysics(),
            mainAxisExtent: 56,
            crossAxisCount: 5,
            itemBuilder: (_, index) {
              return Stack(
                      children: [
                        SizedBox(
                          height: 55,
                          width: 55,
                          child: ClipRRect(
                            borderRadius: const BorderRadiusDirectional.all(
                                Radius.circular(TSizes.sm)),
                            child: Image.asset(
                              images[index],
                              fit: BoxFit.fill,
                            ),
                          ),
                        ),
                        PositionedDirectional(
                          top: 4,
                          end: 4,
                          child: TCircularIcon(
                            onPressed: () => images.removeAt(index),
                            icon: TIcons.clearIcon,
                            padding: TSizes.xs,
                            height: TSizes.md,
                            width: TSizes.md,
                          ),
                        ),
                      ],
                    );
            },
          ),
        ),
      ],
    );
  }
}
