part of 'home_bloc.dart';

@immutable
sealed class HomeEvent {}

class ChangeLanguageEvent extends HomeEvent {
  final String languageCode;

  ChangeLanguageEvent(this.languageCode);
}

class HomeLoadedEvent extends HomeEvent {}
