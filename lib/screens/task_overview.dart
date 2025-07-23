import 'dart:convert';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:frontend/models/account.dart';
import 'package:frontend/models/home_group.dart';
import 'package:frontend/models/plant.dart';
import 'package:frontend/models/plant_care_done.dart';
import 'package:frontend/models/plant_care_rule.dart';
import 'package:frontend/services/api_client.dart';
import 'package:frontend/services/home_group_service.dart';
import 'package:frontend/services/image_service.dart';
import 'package:frontend/services/plant_care_done_service.dart';
import 'package:frontend/services/plant_service.dart';
import 'package:frontend/widgets/custom_button_widget.dart';
import 'package:frontend/widgets/custom_scaffold_widget.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TaskOverview extends StatefulWidget {
  final List<Plant> plants;
  final List<PlantCareRule> rules;
  final String homeId;
  const TaskOverview(
      {super.key,
      required this.plants,
      required this.rules,
      required this.homeId});

  @override
  State<TaskOverview> createState() => _TaskOverviewState();
}

class _TaskOverviewState extends State<TaskOverview> {
  late final PlantService plantService;
  late final PlantCareDoneService plantCareDoneService;
  late final ImageService imageService;
  late final HomeGroupService groupService;

  final List<HomeGroup> groups = [];
  List<PlantCareDone?> lastDones = [];

  bool _loading = true;
  final ruleTypes = [
    (
      type: 'water',
      icon: Icons.water_drop_outlined,
    ),
    (
      type: 'prune',
      icon: Icons.cut_rounded,
    ),
    (
      type: 'sunlight',
      icon: Icons.wb_sunny_outlined,
    ),
    (
      type: 'custom',
      icon: Icons.auto_awesome_rounded,
    ),
  ];

  @override
  void initState() {
    super.initState();
    plantService = PlantService(ApiClient('http://10.0.2.2:8080/api'));
    imageService = ImageService(ApiClient('http://10.0.2.2:8080/api'));
    plantCareDoneService =
        PlantCareDoneService(ApiClient('http://10.0.2.2:8080/api'));
    groupService = HomeGroupService(ApiClient('http://10.0.2.2:8080/api'));
    getGroupsForPlants();
    getLastDonesForPlants();
  }

  @override
  Widget build(BuildContext context) {
    return CustomScaffoldWidget(
      children: [
        SizedBox(
          width: double.infinity,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(
                'These are your tasks today!',
                style: Theme.of(context)
                    .textTheme
                    .headlineSmall!
                    .copyWith(color: Theme.of(context).colorScheme.onSurface),
              ),
              Text(
                'Just tap the icon after completing a task!',
                style: Theme.of(context).textTheme.labelMedium!.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 64,
        ),
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (int i = 0; i < widget.plants.length; i++)
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 4),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Container(
                        width: 400,
                        height: 100,
                        color:
                            Theme.of(context).colorScheme.surfaceContainerHigh,
                        child: Stack(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(16),
                              child: ShaderMask(
                                shaderCallback: (bounds) => LinearGradient(
                                  begin: Alignment.centerLeft,
                                  end: Alignment.centerRight,
                                  colors: [
                                    Colors.white70,
                                    Colors.white24,
                                    Colors.transparent
                                  ],
                                  stops: [0, .4, 1],
                                ).createShader(bounds),
                                blendMode: BlendMode.dstIn,
                                child: SizedBox.expand(
                                  child: Image.memory(
                                    widget.plants[i].image!,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                            ),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(16),
                              child: BackdropFilter(
                                filter: ImageFilter.blur(
                                  sigmaX: 0,
                                  sigmaY: 0,
                                ),
                                child: SizedBox.expand(),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(
                                top: 16,
                                bottom: 16,
                                left: 32,
                                right: 16,
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        spacing: 8,
                                        textBaseline: TextBaseline.alphabetic,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.baseline,
                                        children: [
                                          Text(
                                            widget.plants[i].name,
                                            style: Theme.of(context)
                                                .textTheme
                                                .headlineSmall!
                                                .copyWith(
                                                  color: Theme.of(context)
                                                      .colorScheme
                                                      .onSurfaceVariant,
                                                  fontFamily: 'BigCaslon',
                                                  fontWeight: FontWeight.bold,
                                                ),
                                          ),
                                          Text(
                                            groups.isNotEmpty
                                                ? groups[i].publicName
                                                : '',
                                            style: Theme.of(context)
                                                .textTheme
                                                .labelSmall!
                                                .copyWith(
                                                  color: Theme.of(context)
                                                      .colorScheme
                                                      .onSurface,
                                                ),
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ],
                                      ),
                                      Expanded(
                                        child: Align(
                                          alignment: Alignment.bottomCenter,
                                          child: Row(
                                            spacing: 4,
                                            children: [
                                              Icon(
                                                PlantCareRule.getIconForRule(
                                                  widget.rules[i],
                                                ),
                                                size: 20,
                                                color: Theme.of(context)
                                                    .colorScheme
                                                    .primary,
                                              ),
                                              Text(
                                                // widget.plants[i].groupId ??
                                                //     DateFormat.yMMMMEEEEd()
                                                //         .format(
                                                //       DateTime.now(),
                                                //     ),
                                                lastDones.isNotEmpty &&
                                                        lastDones[i] != null
                                                    ? DateFormat(
                                                        'EEEE d MMMM y HH:mm',
                                                      ).format(
                                                        lastDones[i]!
                                                            .completedAt!,
                                                      )
                                                    : '',

                                                style: Theme.of(context)
                                                    .textTheme
                                                    .labelSmall!
                                                    .copyWith(
                                                      color: Theme.of(context)
                                                          .colorScheme
                                                          .onSurface,
                                                    ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  Center(
                                    child: GestureDetector(
                                      onTap: () async {
                                        final success =
                                            await handleTaskCompleted(i);
                                        if (success != null && success) {
                                          setState(() {
                                            widget.rules.removeAt(i);
                                            widget.plants.removeAt(i);
                                          });
                                        }
                                      },
                                      child: Padding(
                                        padding: EdgeInsets.only(right: 24),
                                        child: Icon(
                                          PlantCareRule.getIconForRule(
                                            widget.rules[i],
                                          ),
                                          color: Theme.of(context)
                                              .colorScheme
                                              .primary,
                                          size: 36,
                                        ),
                                      ),
                                    ),
                                  )
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Future<bool?> handleTaskCompleted(int i) {
    return showModalBottomSheet<bool>(
      context: context,
      backgroundColor: Theme.of(context).colorScheme.surface,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return Padding(
              padding:
                  EdgeInsetsGeometry.symmetric(horizontal: 24, vertical: 32),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Task Done?',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  SizedBox(
                    height: 32,
                  ),
                  Text(
                    'Have you really completed the task "${widget.rules[i].publicName}" for the plant "${widget.plants[i].name}"?',
                  ),
                  SizedBox(
                    height: 64,
                  ),
                  CustomButtonWidget(
                    text: 'Of course!',
                    onTap: () async {
                      final prefs = await SharedPreferences.getInstance();
                      final jsonString = prefs.getString('account');
                      if (jsonString == null) return;

                      final Map<String, dynamic> jsonMap =
                          jsonDecode(jsonString);

                      final account = Account.fromJson(jsonMap);
                      final done = PlantCareDone(
                        details:
                            '${PlantCareRule.getPlantCareRuleType(widget.rules[i])};${account.id!}',
                        completedAt: DateTime.timestamp(),
                      );
                      plantCareDoneService
                          .createDone(
                        widget.rules[i].id!,
                        account.id!,
                        done,
                      )
                          .then((value) {
                        Navigator.of(context).pop(true);
                      });
                    },
                  ),
                  CustomButtonWidget(
                    text: 'Cancel',
                    isPrimaryType: false,
                    onTap: () {
                      Navigator.of(context).pop();
                    },
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  void getGroupsForPlants() async {
    final allGroups = await groupService.getGroupsByHomeId(widget.homeId);
    for (int i = 0; i < widget.plants.length; i++) {
      for (final g in allGroups) {
        if (g.id! == widget.plants[i].groupId) {
          if (!mounted) return;
          setState(() {
            groups.add(g);
          });
        }
      }
    }
  }

  Future<void> getLastDonesForPlants() async {
    final List<PlantCareDone?> donesList = [];

    for (final rule in widget.rules) {
      try {
        final allDones = await plantCareDoneService.getAllDones(rule.id!);

        if (allDones.isNotEmpty) {
          allDones.sort(
            (a, b) => b.completedAt!.compareTo(a.completedAt!),
          );
          donesList.add(allDones.first);
        } else {
          donesList.add(null);
        }
      } catch (e) {
        donesList.add(null);
      }
    }

    setState(() {
      lastDones = donesList;
    });
  }
}
