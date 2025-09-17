import 'package:entregas/src/domain/interfaces/repositories/interfaces.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DefaultRemoveLocalStorageRepository extends RemoveLocalStorageRepository {
  final Future<SharedPreferences> _future = SharedPreferences.getInstance();

  @override
  Future<void> removeInLocalStorage({required String key}) async {
    final SharedPreferences preferences = await _future;
    await preferences.remove(key);
  }
}
