import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:medsyncplus/config/localization/localization_service.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  String _currentLanguage = 'en';

  HomeBloc() : super(HomeInitial()) {
    on<HomeLoadedEvent>(_onHomeLoaded);
    on<ChangeLanguageEvent>(_onChangeLanguage);
  }

  Future<void> _onHomeLoaded(
    HomeLoadedEvent event,
    Emitter<HomeState> emit,
  ) async {
    emit(HomeLoadingState());
    try {
      // Get saved language from SharedPreferences
      _currentLanguage = await LocalizationService.getSavedLanguage();
      await Future.delayed(const Duration(milliseconds: 500));
      emit(HomeLoadedState(currentLanguage: _currentLanguage));
    } catch (e) {
      emit(HomeErrorState(e.toString()));
    }
  }

  Future<void> _onChangeLanguage(
    ChangeLanguageEvent event,
    Emitter<HomeState> emit,
  ) async {
    try {
      _currentLanguage = event.languageCode;
      // Save language preference to SharedPreferences
      await LocalizationService.saveLanguage(event.languageCode);
      emit(LanguageChangedState(event.languageCode));
      // After changing language, emit loaded state with new language
      await Future.delayed(const Duration(milliseconds: 100));
      emit(HomeLoadedState(currentLanguage: _currentLanguage));
    } catch (e) {
      emit(HomeErrorState(e.toString()));
    }
  }
}
