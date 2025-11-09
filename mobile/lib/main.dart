import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:medsyncplus/app.dart';
import 'package:medsyncplus/config/localization/localization_service.dart';
import 'package:medsyncplus/core/di/dependency_injection.dart';

void main() async {
  await dotenv.load(fileName: ".env");
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  await configureDependencies();
  String savedLanguage = await LocalizationService.getSavedLanguage();

  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('en'), Locale('ne')],
      path: 'assets/translations',
      fallbackLocale: const Locale('en'),
      startLocale: Locale(savedLanguage == 'nep' ? 'ne' : savedLanguage),
      child: const App(),
    ),
  );
}
