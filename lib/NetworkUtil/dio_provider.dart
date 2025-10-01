import 'package:aviz/Constants/string_constants.dart';
import 'package:dio/dio.dart';

class DioProvider {
  static Dio createDio() {
    final dio = Dio(BaseOptions(baseUrl: StringConstants.baseUrl));

    return dio;
  }
}
