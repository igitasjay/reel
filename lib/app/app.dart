import 'package:flip/utils/exports.util.dart';
import 'package:flip/utils/theme/theme.dart';
import 'package:flip/app/services/service.dart';
import 'package:flutter/material.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:provider/provider.dart';

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: AppProviderservices.providers,
      child: GlobalLoaderOverlay(
        overlayColor: Colors.white.withAlpha(50),
        overlayWidgetBuilder: (context) {
          return const Center(child: CircularProgressIndicator());
        },
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme(context),
          home: StudentPlatform(),
        ),
      ),
    );
  }

  //   Widget _getInitialPage() {
  //   final startupVm = getIt.get<StartupVm>();
  //   if (startupVm.isAuthenticated) {
  //     return HomeNav(key: homeNavKey); //HomeNav();
  //   } else if (startupVm.skipOnboarding) {
  //     return HomeNav();
  //   }
  //   // return OnboardScreen();
  //   return HomeNav();
  // }
}
