import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:medsyncplus/features/splash/domain/usecases/load_splash.dart';

part 'splash_event.dart';
part 'splash_state.dart';

@Injectable()
class SplashBloc extends Bloc<SplashScreenEvent, SplashScreenState> {
  final LoadSplashUseCase loadSplashUseCase;

  SplashBloc({required this.loadSplashUseCase}) : super(SplashScreenInitial()) {
    on<SplashScreenStarted>(_onSplashStarted);
  }

  Future<void> _onSplashStarted(
    SplashScreenStarted event,
    Emitter<SplashScreenState> emit,
  ) async {
    await loadSplashUseCase();
    emit(SplashScreenNavigateToHome());
  }
}
