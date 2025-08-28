import 'package:get/get.dart';
import 'languages/arabic.dart';
import 'languages/english.dart';
class AppTranslations extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
        'en_US': English.english,
        'ar_AR': Arabic.arabic,
      };
}
