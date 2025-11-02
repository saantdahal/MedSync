import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medsyncplus/features/presentation/screen/home/bloc/home_bloc.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    context.read<HomeBloc>().add(HomeLoadedEvent());
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<HomeBloc, HomeState>(
      listener: (context, state) {
        if (state is LanguageChangedState) {
          // Language is changed and saved in bloc
          context.setLocale(Locale(state.newLanguage));
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text('home.title'.tr()),
          elevation: 0,
          actions: [
            PopupMenuButton<String>(
              onSelected: (String languageCode) {
                // Trigger bloc event to save language and change it
                context.read<HomeBloc>().add(ChangeLanguageEvent(languageCode));
              },
              itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
                PopupMenuItem<String>(
                  value: 'en',
                  child: Row(
                    children: [
                      Text(context.locale.languageCode == 'en' ? '✓ ' : ''),
                      const SizedBox(width: 8),
                      const Text('English'),
                    ],
                  ),
                ),
                PopupMenuItem<String>(
                  value: 'ne',
                  child: Row(
                    children: [
                      Text(context.locale.languageCode == 'ne' ? '✓ ' : ''),
                      const SizedBox(width: 8),
                      const Text('नेपाली'),
                    ],
                  ),
                ),
              ],
              icon: const Icon(Icons.language),
            ),
            const SizedBox(width: 8),
          ],
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Welcome Message
                Text(
                  'home.welcome_message'.tr(),
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 24),

                // Quick Access Section
                Text(
                  'home.quick_access'.tr(),
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 12),

                // Quick Access Grid
                GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  children: [
                    _QuickAccessCard(
                      title: 'appointments.title'.tr(),
                      icon: Icons.calendar_today,
                      onTap: () {},
                    ),
                    _QuickAccessCard(
                      title: 'medical_records.title'.tr(),
                      icon: Icons.description,
                      onTap: () {},
                    ),
                    _QuickAccessCard(
                      title: 'prescriptions.title'.tr(),
                      icon: Icons.medication,
                      onTap: () {},
                    ),
                    _QuickAccessCard(
                      title: 'health_metrics.title'.tr(),
                      icon: Icons.monitor_heart,
                      onTap: () {},
                    ),
                  ],
                ),
                const SizedBox(height: 24),

                // Language Section
                Text(
                  'settings.language'.tr(),
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          context
                              .read<HomeBloc>()
                              .add(ChangeLanguageEvent('en'));
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: context.locale.languageCode == 'en'
                              ? Theme.of(context).colorScheme.primary
                              : Colors.grey[300],
                        ),
                        child: Text(
                          'English',
                          style: TextStyle(
                            color: context.locale.languageCode == 'en'
                                ? Colors.white
                                : Colors.black,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          context
                              .read<HomeBloc>()
                              .add(ChangeLanguageEvent('ne'));
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: context.locale.languageCode == 'ne'
                              ? Theme.of(context).colorScheme.primary
                              : Colors.grey[300],
                        ),
                        child: Text(
                          'नेपाली',
                          style: TextStyle(
                            color: context.locale.languageCode == 'ne'
                                ? Colors.white
                                : Colors.black,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _QuickAccessCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final VoidCallback onTap;

  const _QuickAccessCard({
    required this.title,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 40,
              color: Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Text(
                title,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.labelSmall,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
