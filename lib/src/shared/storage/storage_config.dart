import 'package:hive_flutter/hive_flutter.dart';

class StorageConfig {
  static Future<void> init() async {
    await Hive.initFlutter();
    // Adicione aqui a inicialização de boxes, se necessário
  }
}
