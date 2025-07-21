import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:frontend/models/home.dart';
import 'package:frontend/models/plant.dart';
import 'package:frontend/models/plant_care_rule.dart';
import 'package:frontend/services/api_client.dart';
import 'package:frontend/services/image_service.dart';
import 'package:frontend/services/plant_care_rule_service.dart';
import 'package:frontend/services/plant_service.dart';
import 'package:frontend/widgets/custom_scaffold_widget.dart';
import 'package:frontend/widgets/plant_list_widget.dart';
import 'package:frontend/l10n/app_localizations.dart';

class GroupOverview extends StatefulWidget {
  final String groupId;
  final Home home;
  const GroupOverview({super.key, required this.groupId, required this.home});

  @override
  State<GroupOverview> createState() => _GroupOverviewState();
}

class _GroupOverviewState extends State<GroupOverview> {
  List<Plant> plants = [];
  late final PlantService plantService;
  late final ImageService imageService;
  late final PlantCareRuleService plantCareRuleService;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    plantService = PlantService(ApiClient('http://10.0.2.2:8080/api'));
    imageService = ImageService(ApiClient('http://10.0.2.2:8080/api'));

    plantCareRuleService =
        PlantCareRuleService(ApiClient('http://10.0.2.2:8080/api'));
    _loadPlantsAndImages();
  }

  Future<void> _loadPlantsAndImages() async {
    try {
      final data = await plantService.getPlantsByGroupId(widget.groupId);
      setState(() {
        plants = data;
        for (int i = 0; i < plants.length; i++) {
          plants[i].groupId = widget.groupId;
        }
        _loading = false;
      });
    } catch (e) {
      setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return CustomScaffoldWidget(
      children: [
        Expanded(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.only(top: 64, left: 24, right: 24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 24),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        GestureDetector(
                          onTap: () => {
                            setState(() {
                              Navigator.of(context).pushNamed(
                                '/addplant',
                                arguments: {
                                  'groupId': widget.groupId,
                                  'home': widget.home,
                                },
                              ).then((result) {
                                setState(() {
                                  loadPlantData();
                                });
                              });
                            }),
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8.0,
                            ),
                            height: 30,
                            decoration: BoxDecoration(
                              color: Theme.of(context).colorScheme.surfaceDim,
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: Row(
                              spacing: 4,
                              children: [
                                Icon(
                                  Icons.add_box_outlined,
                                  color:
                                      Theme.of(context).colorScheme.onSurface,
                                ),
                                Text(
                                  'Create a new plant',
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: SingleChildScrollView(
                        scrollDirection: Axis.vertical,
                        child: Column(
                          children: [
                            if (plants.isEmpty)
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 24),
                                child: Text(
                                  AppLocalizations.of(context)!
                                      .group_overview_no_plants,
                                  style: TextStyle(
                                      fontSize: 16, color: Colors.grey),
                                ),
                              ),
                            for (final plant in plants)
                              PlantListWidget(
                                plant: plant,
                                home: widget.home,
                                onDelete: () => {
                                  setState(() {
                                    plantService
                                        .deletePlant(widget.groupId, plant.id!)
                                        .then((value) {
                                      setState(() {
                                        plants.remove(plant);
                                      });
                                    });
                                  }),
                                },
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 50,
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  void loadPlantData() {
    plantService.getPlantsByGroupId(widget.groupId).then((data) {
      setState(() {
        plants = data;
      });
    });
  }

  void loadTaskData(Plant plant) {
    plantCareRuleService.getRulesByPlantId(plant.id!).then((data) {
      setPlantRules(plant, data);
    });
  }

  void setPlantRules(Plant plant, List<PlantCareRule> data) {
    for (int i = 0; i < plants.length; i++) {
      if (plants[i].id == plant.id) {
        setState(
          () {
            plants[i].plantCareRules = data;
          },
        );
      }
    }
  }
}
