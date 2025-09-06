import 'package:shared_preferences/shared_preferences.dart';

class LocalStorage {
  String? cookie;

  getLocalStorage() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();

    return pref.getString('cookies');
  }

  clearLocalStorage() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    await pref.remove('cookies');
  }
}
