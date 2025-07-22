import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:frontend/models/home.dart';
import 'package:frontend/models/plant.dart';
import 'package:frontend/models/plant_care_rule.dart';
import 'package:frontend/services/api_client.dart';
import 'package:frontend/services/image_service.dart';
import 'package:frontend/services/plant_service.dart';
import 'package:frontend/widgets/custom_scaffold_widget.dart';
import 'package:frontend/widgets/plant_list_widget.dart';
import 'package:intl/intl.dart';

class TaskOverview extends StatefulWidget {
  final List<Plant> plants;
  final List<PlantCareRule> rules;
  const TaskOverview({super.key, required this.plants, required this.rules});

  @override
  State<TaskOverview> createState() => _TaskOverviewState();
}

class _TaskOverviewState extends State<TaskOverview> {
  late final PlantService plantService;
  late final ImageService imageService;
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
    // _loadPlantsAndImages();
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
                        child: Expanded(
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
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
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
                                              widget.plants[i].groupId ??
                                                  'Group',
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
                                                  widget.plants[i].groupId ??
                                                      DateFormat.yMMMMEEEEd()
                                                          .format(
                                                        DateTime.now(),
                                                      ),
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
                                        onTap: () {},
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
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
