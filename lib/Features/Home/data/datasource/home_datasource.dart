import 'package:aviz/Features/Home/data/model/promotion.dart';
import 'package:aviz/NetworkUtil/api_exception.dart';
import 'package:dio/dio.dart';

abstract class IHomeDataSource {
  Future<List<Promotion>> getHotPromotions();
}

class HomeDatasource extends IHomeDataSource {
  final Dio _dio;

  HomeDatasource(this._dio);
  @override
  Future<List<Promotion>> getHotPromotions() async {
    try {
      Map<String, dynamic> promotionQuery = {'filter': 'is_hot=true'};
      var response = await _dio.get(
        'collections/promotion/records',
        queryParameters: promotionQuery,
      );
      return response.data['items']
          .map<Promotion>((json) => Promotion.fromJson(json))
          .toList();
    } on DioException catch (dioException) {
      throw ApiException(
        dioException.response?.statusCode ?? 0,
        dioException.message,
      );
    } catch (e) {
      throw ApiException(0, "unkown");
    }
  }
}
