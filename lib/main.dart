import 'package:flutter/material.dart';
import 'package:frontend/models/plant.dart';
import 'package:frontend/models/plant_care_rule.dart';
import 'package:frontend/providers/theme_provider.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:frontend/models/account.dart';
import 'package:frontend/models/home.dart';
import 'package:frontend/screens/add_plant.dart';
import 'package:frontend/screens/dashboard.dart';
import 'package:frontend/screens/group_overview.dart';
import 'package:frontend/screens/home_activity_history.dart';
import 'package:frontend/screens/home_overview.dart';
import 'package:frontend/screens/plant_overview.dart';
import 'package:frontend/screens/profile.dart';
import 'package:frontend/screens/sign_in.dart';
import 'package:frontend/screens/sing_up.dart';
import 'package:frontend/screens/start.dart';
import 'package:frontend/screens/task_overview.dart';
import 'package:frontend/l10n/app_localizations.dart';
import 'package:frontend/util/themes.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final themeProvider = ThemeProvider();
  await themeProvider.loadThemeMode();
  runApp(
    ChangeNotifierProvider.value(
      value: themeProvider,
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();
    return MaterialApp(
      title: 'Powerplants',
      theme: lightTheme,
      darkTheme: darkTheme,
      themeMode: themeProvider.themeMode,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: const [Locale('en'), Locale('de')],
      onGenerateRoute: (settings) {
        final routes = <String, WidgetBuilder>{
          '/start': (context) => const Start(),
          '/signin': (context) => const SignIn(),
          '/signup': (context) => const SignUp(),
          '/homeoverview': (context) {
            final account =
                ModalRoute.of(context)!.settings.arguments as Account;
            return HomeOverview(account: account);
          },
          '/dashboard': (context) {
            final args = ModalRoute.of(context)!.settings.arguments
                as Map<String, dynamic>;
            final Home home = args['home'];
            final Account account = args['account'];
            return Dashboard(home: home, account: account);
          },
          '/groupoverview': (context) {
            final args = ModalRoute.of(context)!.settings.arguments
                as Map<String, dynamic>;
            final Home home = args['home'];
            final String groupId = args['groupId'];
            return GroupOverview(groupId: groupId, home: home);
          },
          '/plantoverview': (context) {
            final args = ModalRoute.of(context)!.settings.arguments
                as Map<String, dynamic>;
            final Home home = args['home'];
            final Plant plant = args['plant'];

            return PlantOverview(
              plant: plant,
              home: home,
            );
          },
          '/taskoverview': (context) {
            final args = ModalRoute.of(context)!.settings.arguments
                as Map<String, dynamic>;
            final List<Plant> plants = args['plants'];
            final List<PlantCareRule> rules = args['rules'];
            final String homeId = args['homeId'];
            return TaskOverview(
              plants: plants,
              rules: rules,
              homeId: homeId,
            );
          },
          '/profile': (context) => const Profile(),
          '/homeactivityhistory': (context) => HomeActivityHistory(
                homeId: ModalRoute.of(context)!.settings.arguments as String,
              ),
          '/addplant': (context) {
            final args = ModalRoute.of(context)!.settings.arguments
                as Map<String, dynamic>;
            final Home home = args['home'];
            final String groupId = args['groupId'];
            return AddPlant(groupId: groupId, home: home);
          },
        };
        final builder = routes[settings.name];
        return PageRouteBuilder(
          settings: settings,
          pageBuilder: (ctx, anim, sec) => builder!(ctx),
          transitionDuration: const Duration(milliseconds: 200), // ← faster!
          reverseTransitionDuration:
              const Duration(milliseconds: 200), // ← match on pop
          transitionsBuilder: (ctx, anim, sec, child) {
            return SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(1, 0),
                end: Offset.zero,
              ).chain(CurveTween(curve: Curves.easeOut)).animate(anim),
              child: child,
            );
          },
        );
      },
      initialRoute: '/',
      home: const SignIn(),
    );
  }
}
