import 'package:alama/data/services/exporter.dart'
    show FormState, TextEditingController;
import 'package:flutter/material.dart' show GlobalKey;
import 'package:get/get.dart';

class AccidentInfoFormController extends GetxController {
  static AccidentInfoFormController get instance => Get.find();

  final accidentInfoFormKey = GlobalKey<FormState>();

  final accidentSiteLocation = TextEditingController();
  final accidentDateController = TextEditingController();
  final accidentTimeController = TextEditingController();
  final accidentLocationController = TextEditingController();
  final partiesInvolvedController = TextEditingController();
  final descriptionController = TextEditingController();
  final timeOfAccidentController = TextEditingController();
  final otherAccidentTypeController = TextEditingController();

  final RxString accidentType = ''.obs;
  final RxInt hasContactedTraffic = 0.obs;


  @override
  void onClose() {
    accidentSiteLocation.dispose();
    accidentDateController.dispose();
    accidentTimeController.dispose();
    accidentLocationController.dispose();
    partiesInvolvedController.dispose();
    descriptionController.dispose();
    timeOfAccidentController.dispose();
    super.onClose();
  }

}
