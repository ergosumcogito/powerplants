import 'package:flutter/material.dart';
import 'package:frontend/models/plant_care_rule.dart';
import 'package:frontend/widgets/custom_activity_list_widget.dart';
import 'package:frontend/widgets/custom_scaffold_widget.dart';

class HomeActivityHistory extends StatefulWidget {
  final String homeId;
  const HomeActivityHistory({super.key, required this.homeId});

  @override
  State<HomeActivityHistory> createState() => _HomeActivityHistoryState();
}

class _HomeActivityHistoryState extends State<HomeActivityHistory> {
  List<PlantCareRule>? plantCarerulesDone;

  @override
  void initState() {
    super.initState();
    loadActivities();
  }

  @override
  Widget build(BuildContext context) {
    if (plantCarerulesDone == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return CustomScaffoldWidget(
      useScrolling: true,
      children: List.generate(
        plantCarerulesDone!.length,
        (int index) => CustomActivityListWidget(
          plantName: plantCarerulesDone![index].publicName,
        ),
      ),
    );
  }

  void loadActivities() async {
    //load PlantCareDone content

    setState(() {
      //Temp
      plantCarerulesDone = List.generate(30, (int index) {
        return DoneRule(
            publicName: 'Done Number $index',
            enabled: true,
            cron: '$index $index $index',
            instructions: 'Do something #$index',
            completedBy: 'User #$index',
            details: 'Nothing of note $index',
            completedAt: DateTime.now());
      });
    });
  }
}
