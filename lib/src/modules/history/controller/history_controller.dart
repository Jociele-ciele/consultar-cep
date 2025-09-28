import 'package:mobx/mobx.dart';
import '../../home/model/address_model.dart';
import '../../../shared/storage/storage_config.dart';
import 'package:hive/hive.dart';

part 'history_controller.g.dart';

class HistoryController = _HistoryControllerBase with _$HistoryController;

abstract class _HistoryControllerBase with Store {
  @observable
  ObservableList<AddressModel> history = ObservableList<AddressModel>();

  @action
  Future<void> loadHistory() async {
    await StorageConfig.init();
    var box = await Hive.openBox('address_history');
    final items = box.values.map((e) => AddressModel.fromJson(Map<String, dynamic>.from(e))).toList();
    history = ObservableList<AddressModel>.of(items);
  }
}
