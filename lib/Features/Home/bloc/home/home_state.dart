part of 'home_bloc.dart';

@immutable
sealed class HomeState {}

final class HomeInitialState extends HomeState {}

final class HomeRequestSuccessState extends HomeState {
  final Either<String, List<Promotion>> hotPromotions;

  HomeRequestSuccessState(this.hotPromotions);
}

final class HomeLoadingState extends HomeState {}
