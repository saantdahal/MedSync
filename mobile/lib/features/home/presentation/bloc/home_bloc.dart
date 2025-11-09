import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:meta/meta.dart';
import 'package:medsyncplus/features/home/domain/usecases/get_current_language.dart';
import 'package:medsyncplus/features/home/domain/usecases/save_language.dart';

part 'home_event.dart';
part 'home_state.dart';

@Injectable()
class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final GetCurrentLanguageUseCase getCurrentLanguageUseCase;
  final SaveLanguageUseCase saveLanguageUseCase;

  String _currentLanguage = 'en';

  HomeBloc({
    required this.getCurrentLanguageUseCase,
    required this.saveLanguageUseCase,
  }) : super(HomeInitial()) {
    on<HomeLoadedEvent>(_onHomeLoaded);
    on<ChangeLanguageEvent>(_onChangeLanguage);
  }

  Future<void> _onHomeLoaded(
    HomeLoadedEvent event,
    Emitter<HomeState> emit,
  ) async {
    emit(HomeLoadingState());
    try {
      _currentLanguage = await getCurrentLanguageUseCase();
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
      await saveLanguageUseCase(event.languageCode);
      emit(LanguageChangedState(event.languageCode));
      await Future.delayed(const Duration(milliseconds: 100));
      emit(HomeLoadedState(currentLanguage: _currentLanguage));
    } catch (e) {
      emit(HomeErrorState(e.toString()));
    }
  }
}
