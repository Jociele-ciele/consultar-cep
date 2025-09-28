import 'package:dio/dio.dart';
import '../../../http/dio_config.dart';
import '../model/address_model.dart';

class AddressRepository {
  final Dio _dio = DioConfig.getDio();

  Future<AddressModel?> fetchAddressByCep(String cep) async {
    try {
      final response = await _dio.get('/$cep/json');
      if (response.statusCode == 200 && response.data != null && response.data['erro'] != true) {
        return AddressModel.fromJson(response.data);
      }
      return null;
    } catch (e) {
      return null;
    }
  }
}
