import 'package:flutter/material.dart';
import 'package:frontend/models/plant.dart';
import 'package:frontend/models/plant_care_done.dart';
import 'package:frontend/models/plant_care_rule.dart';
import 'package:frontend/services/api_client.dart';
import 'package:frontend/services/home_group_service.dart';
import 'package:frontend/services/plant_care_done_service.dart';
import 'package:frontend/services/plant_care_rule_service.dart';
import 'package:frontend/services/plant_service.dart';
import 'package:frontend/widgets/custom_activity_list_widget.dart';
import 'package:frontend/widgets/custom_scaffold_widget.dart';

class HomeActivityHistory extends StatefulWidget {
  final String homeId;
  const HomeActivityHistory({super.key, required this.homeId});

  @override
  State<HomeActivityHistory> createState() => _HomeActivityHistoryState();
}

class _HomeActivityHistoryState extends State<HomeActivityHistory> {
  bool _loading = true;
  List<Map<String, dynamic>> activities = [];

  late final HomeGroupService _groupService;
  late final PlantService _plantService;
  late final PlantCareRuleService _ruleService;
  late final PlantCareDoneService _doneService;

  @override
  void initState() {
    super.initState();
    final client = ApiClient('http://10.0.2.2:8080/api');
    _groupService = HomeGroupService(client);
    _plantService = PlantService(client);
    _ruleService = PlantCareRuleService(client);
    _doneService = PlantCareDoneService(client);
    loadActivities();
  }

  Future<void> loadActivities() async {
    setState(() => _loading = true);

    final List<Map<String, dynamic>> activities = [];

    final groups = await _groupService.getGroupsByHomeId(widget.homeId);

    for (final group in groups) {
      final plants = await _plantService.getPlantsByGroupId(group.id!);

      for (final plant in plants) {
        final rules = await _ruleService.getRulesByPlantId(plant.id!);

        for (final rule in rules) {
          final dones = await _doneService.getAllDones(rule.id!);

          for (final done in dones) {
            // final account = await _accountService.getAccountById(done.)
            activities.add({
              'plant': plant,
              'done': done,
            });
          }
        }
      }
    }

    activities.sort((a, b) {
      final da = a['done'] as PlantCareDone;
      final db = b['done'] as PlantCareDone;
      return db.completedAt!.compareTo(da.completedAt!);
    });

    if (!mounted) return;

    setState(() {
      this.activities = activities;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const CustomScaffoldWidget(
        children: [
          Expanded(
            child: Center(
              child: CircularProgressIndicator(),
            ),
          ),
        ],
      );
    }

    return CustomScaffoldWidget(
      useScrolling: true,
      children: activities.map((activity) {
        final done = activity['done'] as PlantCareDone;
        final plant = activity['plant'] as Plant;
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 4.0),
          child: CustomActivityListWidget(
            plant: plant,
            done: done,
          ),
        );
      }).toList(),
    );
  }
}
