import '../repositories/address_repository.dart';
import '../model/address_model.dart';

class AddressService {
  final AddressRepository _repository = AddressRepository();

  Future<AddressModel?> getAddressByCep(String cep) async {
    return await _repository.fetchAddressByCep(cep);
  }
}
