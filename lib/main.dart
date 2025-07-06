import 'package:flutter/material.dart';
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

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Powerplants',
      theme: lightTheme,
      darkTheme: darkTheme,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: [Locale('en'), Locale('de')],
      routes: {
        '/start': (context) => const Start(),
        '/signin': (context) => const SignIn(),
        '/signup': (context) => const SignUp(),
        '/homeoverview': (context) {
          final account = ModalRoute.of(context)!.settings.arguments as Account;
          return HomeOverview(
            account: account,
          );
        },
        '/dashboard': (context) {
          final args = ModalRoute.of(context)!.settings.arguments
              as Map<String, dynamic>;
          final Home home = args['home'];
          final Account account = args['account'];
          return Dashboard(
            home: home,
            account: account,
          );
        },
        '/groupoverview': (context) {
          final args = ModalRoute.of(context)!.settings.arguments
              as Map<String, dynamic>;
          final Home home = args['home'];
          final String groupId = args['groupId'];
          return GroupOverview(groupId: groupId, home: home);
        },
        '/plantoverview': (context) => const PlantOverview(),
        '/taskoverview': (context) => const TaskOverview(),
        '/profile': (context) => const Profile(),
        '/homeactivityhistory': (context) => const HomeActivityHistory(),
        '/addplant': (context) {
          final args = ModalRoute.of(context)!.settings.arguments
              as Map<String, dynamic>;

          final Home home = args['home'];
          final String groupId = args['groupId'];
          return AddPlant(groupId: groupId, home: home);
        },
      },
      // Dark-Variante
      themeMode: ThemeMode.system,
      home: SignIn(),
    );
  }
}
