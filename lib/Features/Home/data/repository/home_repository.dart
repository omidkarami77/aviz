import 'package:aviz/Features/Home/data/datasource/home_datasource.dart';
import 'package:aviz/Features/Home/data/model/promotion.dart';
import 'package:aviz/NetworkUtil/api_exception.dart';
import 'package:dartz/dartz.dart';

abstract class IHomeRepository {
  Future<Either<String, List<Promotion>>> getHotPromotions();
}

class HomeRepository extends IHomeRepository {
  final IHomeDataSource _homeDataSource;

  HomeRepository(this._homeDataSource);

  @override
  Future<Either<String, List<Promotion>>> getHotPromotions() async {
    try {
      final promotions = await _homeDataSource.getHotPromotions();
      return Right(promotions);
    } on ApiException catch (e) {
      return Left(e.message ?? "خطای ناشناخته");
    }
  }
}
