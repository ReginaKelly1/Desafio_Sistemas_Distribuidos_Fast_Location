import 'package:hive_flutter/hive_flutter.dart';
import '../../modules/home/model/address_model.dart';

class HiveConfig {
  static const String addressesBoxName = 'addresses';
  static const String searchHistoryBoxName = 'search_history';

  static Future<void> initialize() async {
    // Inicializa o Hive para Flutter
    await Hive.initFlutter();
    
    // Registra os adapters
    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(AddressModelAdapter());
    }
  }

  static Future<Box<T>> openBox<T>(String boxName) async {
    if (Hive.isBoxOpen(boxName)) {
      return Hive.box<T>(boxName);
    }
    return await Hive.openBox<T>(boxName);
  }

  static Future<void> closeAllBoxes() async {
    await Hive.close();
  }

  static Future<void> clearBox(String boxName) async {
    final box = await openBox(boxName);
    await box.clear();
  }
}