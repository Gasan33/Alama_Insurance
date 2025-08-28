import 'dart:io';
import 'package:alama/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:get/get.dart';

import '../../../utils/constants/colors.dart';
import '../../../utils/constants/sizes.dart';

class UploadField extends StatelessWidget {
  final String title;
  final String iconPath;
  final RxBool isFileSelected;
  final Rx<File?> file;
  final VoidCallback onTap;
  final RxString errorText;
  final double height;
  final String? Function(File?)? validator;

  const UploadField({
    super.key,
    required this.title,
    required this.iconPath,
    required this.isFileSelected,
    required this.file,
    required this.onTap,
    required this.errorText,
    this.validator,  this.height=200,
  });

  /// Validate this field and return true if valid
  bool validate() {
    if (validator != null) {
      final result = validator!(file.value);
      errorText.value = result ?? '';
      return result == null;
    }
    errorText.value = '';
    return true;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        onTap();
        // ❌ don’t call validate() here
        // validation should be triggered by the parent form
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            height: height,
            child: Obx(() {
              return DottedBorder(
                options: RoundedRectDottedBorderOptions(
                  color: errorText.value.isNotEmpty
                      ? TColors.red
                      : TColors.primary,
                  dashPattern: const [2, 2],
                  strokeWidth: 1,
                  radius: Radius.circular(TSizes.md),
                  padding: const EdgeInsets.all(TSizes.xs),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(TSizes.md),
                  child: isFileSelected.value && file.value != null
                      ? Image.file(
                          file.value!,
                          fit: BoxFit.fill,
                          width: double.infinity,
                        )
                      : TRoundedContainer(
                          backgroundColor: TColors.secondary,
                          width: double.infinity,
                          showBorder: false,
                          padding: const EdgeInsets.all(20),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SvgPicture.asset(
                                iconPath,
                                height: 56,
                                width: 56,
                                fit: BoxFit.contain,
                                colorFilter:  ColorFilter.mode(
                                  errorText.value.isNotEmpty?TColors.red: Colors.grey,
                                  BlendMode.srcIn,
                                ),
                              ),
                              const SizedBox(height: 12),
                              Text(
                                title,
                                textAlign: TextAlign.center,
                                style: Theme.of(context).textTheme.labelMedium,
                              ),
                            ],
                          ),
                        ),
                ),
              );
            }),
          ),
          Obx(() {
            return errorText.value.isNotEmpty
                ? Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Text(
                      errorText.value,
                      style: Theme.of(context).textTheme.labelSmall!.copyWith(color: TColors.red),
                    ),
                  )
                : const SizedBox.shrink();
          }),
        ],
      ),
    );
  }
}
