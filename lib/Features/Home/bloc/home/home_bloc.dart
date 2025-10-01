import 'package:aviz/Features/Home/data/model/promotion.dart';
import 'package:aviz/Features/Home/data/repository/home_repository.dart';
import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:meta/meta.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final IHomeRepository _homeRepository;

  HomeBloc(this._homeRepository) : super(HomeInitialState()) {
    on<HomeGetInitlizeData>((event, emit) async {
      emit(HomeLoadingState());
      final hotPromotionsList = await _homeRepository.getHotPromotions();
      emit(HomeRequestSuccessState(hotPromotionsList));
    });
  }
}
