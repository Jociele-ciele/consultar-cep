import 'package:mobx/mobx.dart';
import '../service/address_service.dart';
import '../model/address_model.dart';

part 'home_controller.g.dart';

class HomeController = _HomeControllerBase with _$HomeController;

abstract class _HomeControllerBase with Store {
  final AddressService _service = AddressService();

  @observable
  AddressModel? address;

  @observable
  bool isLoading = false;

  @observable
  String errorMessage = '';

  @action
  Future<void> searchCep(String cep) async {
    isLoading = true;
    errorMessage = '';
    address = null;
    final result = await _service.getAddressByCep(cep);
    if (result != null) {
      address = result;
    } else {
      errorMessage = 'Endereço não encontrado ou CEP inválido.';
    }
    isLoading = false;
  }
}
