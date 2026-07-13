import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'profile_model.dart';

class ProfileRepository {
  static const _key = 'profiles';

  Future<List<Profile>> load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_key);
    if (raw == null) return [];
    final list = jsonDecode(raw) as List;
    return list.map((e) => Profile.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<void> save(List<Profile> profiles) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = jsonEncode(profiles.map((p) => p.toJson()).toList());
    await prefs.setString(_key, raw);
  }
}
