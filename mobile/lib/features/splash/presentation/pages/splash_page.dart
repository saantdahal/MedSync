import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medsyncplus/core/constants/images.dart';
import 'package:medsyncplus/core/di/dependency_injection.dart';
import 'package:medsyncplus/features/home/presentation/pages/home_page.dart';
import 'package:medsyncplus/features/home/presentation/bloc/home_bloc.dart';
import 'package:medsyncplus/features/splash/presentation/bloc/splash_bloc.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    // Trigger the splash event
    context.read<SplashBloc>().add(SplashScreenStarted());
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<SplashBloc, SplashScreenState>(
      listener: (context, state) {
        if (state is SplashScreenNavigateToHome) {
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(
              builder: (_) => BlocProvider(
                create: (context) => getIt<HomeBloc>(),
                child: const HomePage(),
              ),
            ),
          );
        }
      },
      child: Scaffold(
        body: Center(
          child: Image.asset(
            AppImages.logo,
            width: 150,
            height: 150,
          ),
        ),
      ),
    );
  }
}
