import 'package:dio/dio.dart';

class DioConfig {
  static Dio getDio() {
    final dio = Dio();
    dio.options.baseUrl = 'https://viacep.com.br/ws';
  dio.options.connectTimeout = 10000; // 10 segundos
  dio.options.receiveTimeout = 10000; // 10 segundos
    return dio;
  }
}
