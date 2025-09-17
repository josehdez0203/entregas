import 'package:entregas/src/domain/interfaces/repositories/interfaces.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DefaultSaveLocalStorageRepository extends SaveLocalStorageRepository {
  final Future<SharedPreferences> _prefs = SharedPreferences.getInstance();

  @override
  Future<void> saveInLocalStorage({
    required String key,
    required String value,
  }) async {
    final SharedPreferences preferences = await _prefs;
    await preferences.setString(key, value);
  }
}
