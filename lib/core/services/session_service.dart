import 'package:shared_preferences/shared_preferences.dart';

class SessionService {

  static Future saveUid(
      String uid) async {

    final pref =
        await SharedPreferences
            .getInstance();

    await pref.setString(
      "uid",
      uid,
    );
  }

  static Future<String?>
      getUid() async {

    final pref =
        await SharedPreferences
            .getInstance();

    return pref.getString("uid");
  }

  static Future logout() async {

    final pref =
        await SharedPreferences
            .getInstance();

    await pref.clear();
  }
}