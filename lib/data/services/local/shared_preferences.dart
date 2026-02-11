import 'package:shared_preferences/shared_preferences.dart';

class SharedPreference{
  SharedPreference._();
  final instance = SharedPreference._();
  Future<void> saveUser(String id, String name) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString('user_id', id);
    await prefs.setString('user_name', name);

  }

  Future<Map<String, String>> getUser() async {
    final prefs = await SharedPreferences.getInstance();

    final id = prefs.getString('user_id') ?? '';
    final name = prefs.getString('user_name') ?? '';

    return {'id': id, 'name': name};
  }

}