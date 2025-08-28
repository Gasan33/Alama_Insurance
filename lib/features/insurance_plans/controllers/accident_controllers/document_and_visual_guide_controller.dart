import 'dart:io';

import 'package:alama/data/services/exporter.dart'
    show FormState;
import 'package:flutter/material.dart' show GlobalKey;
import 'package:get/get.dart';

class DocumentAndVisualGuideController extends GetxController {
  static DocumentAndVisualGuideController get instance => Get.find();

  final documentAndVisualGuideFormKey = GlobalKey<FormState>();
  final List<Rx<File?>> fileDocuments = List.generate(4, (_) => Rx<File?>(null));
  final List<RxBool> isFileSelected = List.generate(4, (_) => false.obs);

  final RxList<RxBool> isFileImage = List.generate(6, (_) => false.obs).obs;
  final RxList<Rx<File?>> fileImages = List<Rx<File?>>.generate(6, (_) =>  File("").obs).obs;



}
