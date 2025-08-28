import '../../../../data/services/exporter.dart';

class ServiceRequestTypeController extends GetxController{
  static ServiceRequestTypeController get instance => Get.find();

  final serviceRequestTypeFormKey = GlobalKey<FormState>();

  final RxInt selectedServiceIndex = (-1).obs;
  final RxString selectedServiceTitle = ''.obs;
}