part of 'home_bloc.dart';

@immutable
sealed class HomeState {}

final class HomeInitial extends HomeState {}

final class HomeLoadingState extends HomeState {}

final class HomeLoadedState extends HomeState {
  final String currentLanguage;

  HomeLoadedState({this.currentLanguage = 'en'});
}

final class LanguageChangedState extends HomeState {
  final String newLanguage;

  LanguageChangedState(this.newLanguage);
}

final class HomeErrorState extends HomeState {
  final String message;

  HomeErrorState(this.message);
}
