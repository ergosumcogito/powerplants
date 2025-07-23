import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:frontend/models/account.dart';
import 'package:frontend/models/home.dart';
import 'package:frontend/models/home_group.dart';
import 'package:frontend/models/plant.dart';
import 'package:frontend/models/plant_care_done.dart';
import 'package:frontend/providers/theme_provider.dart';
import 'package:frontend/services/api_client.dart';
import 'package:frontend/services/home_group_service.dart';
import 'package:frontend/services/home_service.dart';
import 'package:frontend/services/plant_care_done_service.dart';
import 'package:frontend/services/plant_care_rule_service.dart';
import 'package:frontend/services/plant_service.dart';
import 'package:frontend/widgets/custom_activity_list_widget.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  final settings =
      <({IconData icon, String text, void Function(BuildContext) function})>[
    (
      icon: Icons.invert_colors_on_rounded,
      text: 'Change your theme',
      function: (BuildContext context) {
        context.read<ThemeProvider>().toggleTheme();
      }
    ),
    (
      icon: Icons.language_rounded,
      text: 'Set your language',
      function: (BuildContext context) {},
    ),
  ];
  var colorScheme;
  final lastActivities = [
    'Monstera',
    'Yucca',
    'Philodendron',
    'Fern',
  ];
  var theme;

  Account? account;
  List<Home> homes = [];
  List<HomeGroup> groups = [];
  List<Plant> plants = [];

  final _doneActivities = <Map<String, dynamic>>[];
  bool _loadingActivities = true;
  late final PlantCareDoneService _doneService;

  late final HomeService homeService;
  late final HomeGroupService groupsService;
  late final PlantService plantsService;

  @override
  void initState() {
    super.initState();
    final client = ApiClient('http://10.0.2.2:8080/api');
    homeService = HomeService(client);
    groupsService = HomeGroupService(client);
    plantsService = PlantService(client);
    _doneService = PlantCareDoneService(client);

    _getAccount().then((_) {
      _refreshHomeData();
    });
  }

  Future<void> _getAccount() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString('account');
    if (jsonString == null) return;
    setState(() {
      account = Account.fromJson(jsonDecode(jsonString));
    });
  }

  void _refreshHomeData() {
    homeService.getAllHomes().then((data) {
      setState(() {
        homes = data;
        groups = [];
        plants = [];

        for (int i = 0; i < homes.length; i++) {
          _refreshGroupData(homes[i].id!, i);
        }
      });

      _loadDoneActivities();
    });
  }

  Future<void> _loadDoneActivities() async {
    if (account == null) return;
    final accountId = account!.id!;
    _doneActivities.clear();

    for (final home in homes) {
      final homeGroups = await groupsService.getGroupsByHomeId(home.id!);
      for (final group in homeGroups) {
        final groupPlants = await plantsService.getPlantsByGroupId(group.id!);
        for (final plant in groupPlants) {
          final rules =
              await PlantCareRuleService(ApiClient('http://10.0.2.2:8080/api'))
                  .getRulesByPlantId(plant.id!);
          for (final rule in rules) {
            final dones = await _doneService.getAllDones(rule.id!);
            for (final done in dones) {
              if (done.details != null && done.details!.contains(accountId)) {
                _doneActivities.add({
                  'plant': plant,
                  'done': done,
                });
              }
            }
          }
        }
      }
    }

    _doneActivities.sort((a, b) {
      final da = (a['done'] as PlantCareDone).completedAt!;
      final db = (b['done'] as PlantCareDone).completedAt!;
      return db.compareTo(da);
    });

    if (!mounted) return;

    setState(() {
      _loadingActivities = false;
    });
  }

  void _refreshGroupData(String homeId, int homeIndex) {
    groupsService.getGroupsByHomeId(homeId).then((data) {
      setState(() {
        groups.addAll(data);

        for (int g = 0; g < data.length; g++) {
          final groupId = data[g].id!;
          plantsService.getPlantsByGroupId(groupId).then((plantList) {
            setState(() {
              plants.addAll(plantList);
            });
          });
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    theme = Theme.of(context);
    colorScheme = ColorScheme.of(context);

    if (account == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      body: Stack(
        children: [
          Image.asset(
            'assets/images/profile_background.jpg',
            height: 250,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
          Positioned(
            top: 200,
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: colorScheme.surface,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(25),
                  topRight: Radius.circular(25),
                ),
              ),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(32.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        GestureDetector(
                          onTap: () => Navigator.of(context).pop(),
                          child: Icon(
                            Icons.arrow_back_ios_new_rounded,
                            color: Theme.of(context).colorScheme.onSurface,
                            size: 32,
                          ),
                        ),
                        GestureDetector(
                          onTap: () async {
                            Navigator.of(context).popUntil(
                              (route) => false,
                            );
                            Navigator.of(context).pushNamed('/signin');
                          },
                          child: Icon(
                            Icons.logout,
                            color: Theme.of(context).colorScheme.onSurface,
                            size: 32,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    account!.publicName!,
                    style: TextStyle(
                      color: colorScheme.onSurface,
                      fontSize: 24,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  Text(
                    account!.id!,
                    style: TextStyle(
                      color: colorScheme.onSurface,
                      fontSize: 14,
                    ),
                  ),
                  SizedBox(
                    height: 24,
                  ),
                  Container(
                    width: 350,
                    height: 100,
                    decoration: BoxDecoration(
                      color: colorScheme.surface,
                      borderRadius: BorderRadius.all(Radius.circular(25)),
                      border: Border.all(
                        color: colorScheme.surfaceDim,
                        width: 2,
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SvgPicture.asset(
                              'assets/icons/plant.svg',
                              width: 24,
                              height: 24,
                              colorFilter: ColorFilter.mode(
                                colorScheme.onSurface,
                                BlendMode.srcIn,
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.only(top: 4),
                              child: Text(
                                plants.length.toString(),
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w900,
                                  color: colorScheme.primary,
                                ),
                              ),
                            ),
                            Text(
                              'Plants',
                              style: TextStyle(
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                        Container(
                          width: 2,
                          color: colorScheme.surfaceDim,
                          margin: EdgeInsets.symmetric(vertical: 12),
                        ),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.done_all_rounded,
                              size: 24,
                              color: colorScheme.onSurface,
                            ),
                            Container(
                              padding: EdgeInsets.only(top: 4),
                              child: Text(
                                groups.length.toString(),
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w900,
                                  color: colorScheme.primary,
                                ),
                              ),
                            ),
                            Text(
                              'Groups',
                              style: TextStyle(
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                        Container(
                          width: 2,
                          color: colorScheme.surfaceDim,
                          margin: EdgeInsets.symmetric(vertical: 8),
                        ),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.house_siding_rounded,
                              size: 24,
                              color: colorScheme.onSurface,
                            ),
                            Container(
                              padding: EdgeInsets.only(top: 4),
                              child: Text(
                                homes.length.toString(),
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w900,
                                  color: colorScheme.primary,
                                ),
                              ),
                            ),
                            Text(
                              'Homes',
                              style: TextStyle(
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Padding(
                      padding: const EdgeInsets.only(
                        left: 24,
                        top: 24,
                      ),
                      child: Text(
                        'Settings',
                        style: TextStyle(
                          fontSize: 20,
                          color: colorScheme.onSurface,
                        ),
                      ),
                    ),
                  ),
                  Container(
                    margin: EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 8,
                    ),
                    child: Column(
                      children: List.generate(
                        settings.length,
                        (index) => buildSettings(index),
                      ),
                    ),
                  ),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Padding(
                      padding: const EdgeInsets.only(
                        left: 24,
                        top: 16,
                      ),
                      child: Text(
                        'Your last activities',
                        style: TextStyle(
                          fontSize: 20,
                          color: colorScheme.onSurface,
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: SingleChildScrollView(
                        child: _loadingActivities
                            ? Center(child: CircularProgressIndicator())
                            : Column(
                                spacing: 4,
                                children: _doneActivities.map((act) {
                                  return CustomActivityListWidget(
                                    plant: act['plant'] as Plant,
                                    done: act['done'] as PlantCareDone,
                                  );
                                }).toList(),
                              ),
                      ),
                    ),
                  )
                ],
              ),
            ),
          ),
          Align(
            alignment: Alignment.topCenter,
            child: Container(
              margin: EdgeInsets.only(top: 112.5),
              height: 175,
              width: 175,
              decoration: BoxDecoration(
                color: colorScheme.surfaceDim,
                borderRadius: BorderRadius.circular(25),
                border: Border.all(color: colorScheme.surface, width: 5),
              ),
              child: Icon(
                Icons.person_outline_rounded,
                color: colorScheme.secondary,
                size: 126,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildSettings(int index) {
    return GestureDetector(
      onTap: () {
        setState(() {
          settings[index].function(context);
        });
      },
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 2),
        height: 50,
        decoration: BoxDecoration(
          color: colorScheme.surfaceDim,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Row(
          spacing: 8,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 16),
              child: Icon(
                settings[index].icon,
                color: colorScheme.onSurface,
              ),
            ),
            Text(settings[index].text),
            Expanded(
              child: Align(
                alignment: Alignment.centerRight,
                child: Padding(
                  padding: const EdgeInsets.only(right: 16),
                  child: Icon(
                    Icons.arrow_forward_ios_rounded,
                    color: colorScheme.onSurface,
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
