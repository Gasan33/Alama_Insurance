import 'dart:async';
import '../constants/text_strings.dart';
import 'storage_utility.dart';

class DBManager {
  final storage = TLocalStorage();


  Future<void> logout() async {
    await storage.removeData("TOKEN");
    await storage.removeData(LocalDBStrings.loginUser);
    await storage.removeData("REMEMBER_ME_PASSWORD");
  }
}
