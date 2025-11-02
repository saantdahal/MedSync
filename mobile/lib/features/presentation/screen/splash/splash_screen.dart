import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medsyncplus/core/constants/images.dart';
import 'package:medsyncplus/features/presentation/screen/home/home_screen.dart';
import 'package:medsyncplus/features/presentation/screen/home/bloc/home_bloc.dart';
import 'package:medsyncplus/features/presentation/screen/splash/bloc/splash_bloc.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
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
                create: (context) => HomeBloc(),
                child: const HomeScreen(),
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
