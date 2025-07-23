import 'dart:io';
import 'dart:math';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:frontend/models/account.dart';
import 'package:frontend/models/home.dart';
import 'package:frontend/models/home_group.dart';
import 'package:frontend/models/plant.dart';
import 'package:frontend/models/plant_care_rule.dart';
import 'package:frontend/services/api_client.dart';
import 'package:frontend/services/home_group_service.dart';
import 'package:frontend/services/plant_care_done_service.dart';
import 'package:frontend/services/plant_care_rule_service.dart';
import 'package:frontend/services/plant_service.dart';
import 'package:frontend/widgets/custom_input_widget.dart';
import 'package:frontend/widgets/custom_label_widget.dart';
import 'package:frontend/widgets/custom_scaffold_widget.dart';
import 'package:frontend/l10n/app_localizations.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';

class Dashboard extends StatefulWidget {
  final Home home;
  final Account account;
  const Dashboard({super.key, required this.home, required this.account});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  List<HomeGroup> groups = [];
  List<Plant> plantsToday = [];
  List<PlantCareRule> rulesToday = [];

  late final HomeGroupService groupService;
  late final PlantService plantService;
  late final PlantCareRuleService plantCareRuleService;
  late final PlantCareDoneService doneService;

  bool _loading = false;

  final List<double> availableFactors = [1.0, 1.25, 1.5];
  List<double> tileFactors = [];

  bool isGroupNameValid = true;
  bool isGroupDescriptionValid = true;
  final TextEditingController groupNameController = TextEditingController();
  final TextEditingController groupDescriptionController =
      TextEditingController();

  File? imageFile;
  final imagePicker = ImagePicker();

  Future<void> _pickImage(ImageSource source) async {
    final picked = await imagePicker.pickImage(
      source: source,
      maxWidth: 800,
      imageQuality: 80,
    );
    if (picked != null) {
      setState(() => imageFile = File(picked.path));
    }
  }

  @override
  void initState() {
    super.initState();
    groupService = HomeGroupService(ApiClient('http://10.0.2.2:8080/api'));
    plantService = PlantService(ApiClient('http://10.0.2.2:8080/api'));
    plantCareRuleService =
        PlantCareRuleService(ApiClient('http://10.0.2.2:8080/api'));
    doneService = PlantCareDoneService(ApiClient('http://10.0.2.2:8080/api'));
    refreshGroupData();
  }

  @override
  Widget build(BuildContext context) {
    const double spacing = 8.0;

    return CustomScaffoldWidget(
      padding: const EdgeInsets.only(left: 0, right: 0, top: 124),
      children: [
        Expanded(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final double totalWidth = constraints.maxWidth;
              final double columnWidth = (totalWidth - spacing) / 2;

              final List<Widget> leftColumnChildren = [];
              final List<Widget> rightColumnChildren = [];

              double leftHeight = 0;
              double rightHeight = 0;

              for (int i = 0; i < groups.length; i++) {
                final double factor = tileFactors[i];
                final double tileHeight = columnWidth * factor;

                final Widget tile = GestureDetector(
                  onTap: () => Navigator.of(context).pushNamed(
                    '/groupoverview',
                    arguments: {'groupId': groups[i].id, 'home': widget.home},
                  ),
                  onLongPress: () {
                    setState(() {
                      showAddDialog(groups[i]);
                    });
                  },
                  child: AspectRatio(
                    aspectRatio: 1 / factor,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          (groups[i].imageId != '')
                              ? Image.memory(
                                  groups[i].image!,
                                  fit: BoxFit.cover,
                                )
                              : Container(
                                  color: Theme.of(context).colorScheme.surface,
                                  child: Center(
                                    child: Icon(
                                      Icons.image_not_supported_outlined,
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onSurfaceVariant,
                                      size: 48,
                                    ),
                                  ),
                                ),
                          (groups[i].imageId != '')
                              ? Align(
                                  alignment: Alignment.bottomCenter,
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(8),
                                    clipBehavior: Clip.hardEdge,
                                    child: BackdropFilter(
                                      filter: ImageFilter.blur(
                                          sigmaX: 5, sigmaY: 5),
                                      child: Container(
                                        width: columnWidth,
                                        height: 100,
                                        color: Theme.of(context)
                                            .colorScheme
                                            .surface
                                            .withAlpha(
                                              100,
                                            ), // semi-transparent on top of the blur
                                        padding: const EdgeInsets.all(8),
                                        child: Text(
                                          groups[i].publicName,
                                          style: Theme.of(context)
                                              .textTheme
                                              .labelLarge!
                                              .copyWith(
                                                color: Theme.of(context)
                                                    .colorScheme
                                                    .onSurface,
                                              ),
                                        ),
                                      ),
                                    ),
                                  ),
                                )
                              : Align(
                                  alignment: Alignment.bottomCenter,
                                  child: Container(
                                    width: columnWidth,
                                    height: 100,
                                    decoration: BoxDecoration(
                                      color: Theme.of(context)
                                          .colorScheme
                                          .surface
                                          .withAlpha(
                                            200,
                                          ),
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Text(
                                        groups[i].publicName,
                                        style: Theme.of(context)
                                            .textTheme
                                            .labelLarge!
                                            .copyWith(
                                              color: Theme.of(context)
                                                  .colorScheme
                                                  .onSurface,
                                            ),
                                      ),
                                    ),
                                  ),
                                ),
                        ],
                      ),
                    ),
                  ),
                );

                if (leftHeight <= rightHeight) {
                  leftColumnChildren.add(tile);
                  leftColumnChildren.add(const SizedBox(height: spacing));
                  leftHeight += tileHeight + spacing;
                } else {
                  rightColumnChildren.add(tile);
                  rightColumnChildren.add(const SizedBox(height: spacing));
                  rightHeight += tileHeight + spacing;
                }
              }

              if (leftColumnChildren.isNotEmpty &&
                  leftColumnChildren.last is SizedBox) {
                leftColumnChildren.removeLast();
              }

              if (rightColumnChildren.isNotEmpty &&
                  rightColumnChildren.last is SizedBox) {
                rightColumnChildren.removeLast();
              }

              return Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              'Good Morning, ',
                              style: Theme.of(context).textTheme.headlineSmall,
                            ),
                            Text(
                              '${widget.account.publicName}',
                              style: Theme.of(context)
                                  .textTheme
                                  .headlineSmall!
                                  .copyWith(
                                      color: Theme.of(context)
                                          .colorScheme
                                          .primary),
                            ),
                            Text(
                              '!',
                              style: Theme.of(context).textTheme.headlineSmall,
                            ),
                          ],
                        ),
                        !_loading
                            ? Text(
                                plantsToday.isNotEmpty
                                    ? 'You have ${plantsToday.length} task${plantsToday.length > 1 ? 's' : ''} today'
                                    : 'No tasks left for today!',
                                style: Theme.of(context).textTheme.labelMedium,
                              )
                            : Text(
                                'Loading your tasks for today...',
                                style: Theme.of(context).textTheme.labelMedium,
                              ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: 8,
                    ),
                    child: buildTasks(plantsToday),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24.0,
                      vertical: 8,
                    ),
                    child: buildActivityHistory(),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24.0,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(24),
                          color: Theme.of(context).colorScheme.surfaceDim,
                        ),
                        child: Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: 8.0,
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'Groups',
                                    style:
                                        Theme.of(context).textTheme.labelLarge,
                                  ),
                                  GestureDetector(
                                    onTap: () => {
                                      setState(() {
                                        showAddDialog(null);
                                      }),
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8.0,
                                      ),
                                      height: 30,
                                      decoration: BoxDecoration(
                                        color: Theme.of(context)
                                            .colorScheme
                                            .surface,
                                        borderRadius: BorderRadius.circular(15),
                                      ),
                                      child: Row(
                                        spacing: 4,
                                        children: [
                                          Icon(
                                            Icons.add_box_outlined,
                                            color: Theme.of(context)
                                                .colorScheme
                                                .onSurface,
                                          ),
                                          Text(
                                            'Create a new group',
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodySmall,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Expanded(
                              child: !_loading
                                  ? SingleChildScrollView(
                                      child: Padding(
                                        padding:
                                            const EdgeInsets.only(bottom: 24.0),
                                        child: Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Expanded(
                                              child: Column(
                                                children: leftColumnChildren,
                                              ),
                                            ),
                                            SizedBox(width: spacing),
                                            Expanded(
                                              child: Column(
                                                children: rightColumnChildren,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    )
                                  : Center(child: CircularProgressIndicator()),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }

  void showAddDialog(HomeGroup? group) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Theme.of(context).colorScheme.surface,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, sheetSetState) {
            return Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomInputWidget(
                    value: group != null ? group.publicName : '',
                    label: 'Group name',
                    hint: 'Enter group name...',
                    isRequired: true,
                    isValid: isGroupNameValid,
                    controller: groupNameController,
                  ),
                  CustomInputWidget(
                    value: group != null ? group.description! : '',
                    label: 'Group description',
                    hint: 'Enter description...',
                    isRequired: true,
                    isValid: isGroupDescriptionValid,
                    controller: groupDescriptionController,
                  ),
                  CustomLabelWidget(
                    label: 'Upload an Image',
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4.0),
                    child: GestureDetector(
                      onTap: () async {
                        final picked = await imagePicker.pickImage(
                          source: ImageSource.gallery,
                          maxWidth: 800,
                          imageQuality: 80,
                        );
                        if (picked != null) {
                          sheetSetState(() {
                            imageFile = File(picked.path);
                          });
                        }
                      },
                      child: Container(
                        width: 64,
                        height: 64,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: Theme.of(context).colorScheme.surfaceDim,
                        ),
                        child: (imageFile != null)
                            ? Image.file(imageFile!, fit: BoxFit.cover)
                            : (group != null && group.image != null)
                                ? Image.memory(group.image!, fit: BoxFit.cover)
                                : Icon(Icons.add_a_photo_rounded, size: 32),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Container(),
                  ),
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: Center(
                      child: GestureDetector(
                        onTap: () async {
                          var isValid = true;
                          sheetSetState(() {
                            isValid = validateGroupInput();
                          });

                          if (isValid) {
                            if (group != null) {
                              final newGroup = HomeGroup(
                                homeId: widget.home.id!,
                                publicName: groupNameController.text,
                                description: 'Test',
                              );
                              if (imageFile == null && group.image != null) {
                                final dir = await getTemporaryDirectory();
                                final file =
                                    File('${dir.path}/${group.imageId}');

                                imageFile = await file.writeAsBytes(
                                  group.image!,
                                  flush: true,
                                );
                              }

                              groupService
                                  .updateGroup(
                                widget.home.id!,
                                group.id!,
                                newGroup,
                                imageFile,
                              )
                                  .then(
                                (value) {
                                  imageFile = null;
                                  refreshGroupData();
                                  Navigator.of(context).pop();
                                },
                              );
                            } else {
                              final newGroup = HomeGroup(
                                homeId: widget.home.id!,
                                publicName: groupNameController.text,
                                description: 'Test',
                              );
                              groupService
                                  .createGroup(
                                widget.home.id!,
                                newGroup,
                                imageFile,
                              )
                                  .then(
                                (value) {
                                  imageFile = null;
                                  refreshGroupData();
                                  Navigator.of(context).pop();
                                },
                              );
                            }
                          }
                          ;
                        },
                        child: Container(
                          margin: EdgeInsets.only(top: 8, bottom: 8),
                          width: 350,
                          height: 50,
                          decoration: BoxDecoration(
                            color: Theme.of(context).colorScheme.primary,
                            borderRadius: BorderRadius.circular(25),
                          ),
                          child: Center(
                            child: Text(
                              AppLocalizations.of(context)!.save,
                              style: Theme.of(context)
                                  .textTheme
                                  .labelLarge!
                                  .copyWith(
                                    color:
                                        Theme.of(context).colorScheme.onPrimary,
                                  ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  group != null
                      ? Align(
                          alignment: Alignment.bottomCenter,
                          child: Center(
                            child: GestureDetector(
                              onTap: () {
                                setState(() {
                                  groupService
                                      .deleteGroup(
                                    widget.home.id!,
                                    group.id!,
                                  )
                                      .then(
                                    (value) {
                                      refreshGroupData();
                                      Navigator.of(context).pop();
                                    },
                                  );
                                });
                              },
                              child: Container(
                                margin: EdgeInsets.only(top: 8, bottom: 36),
                                width: 350,
                                height: 50,
                                decoration: BoxDecoration(
                                    color:
                                        Theme.of(context).colorScheme.surface,
                                    borderRadius: BorderRadius.circular(25),
                                    border: Border.all(
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onSurface,
                                      width: 2,
                                    )),
                                child: Center(
                                  child: Text(
                                    'delete',
                                    style: Theme.of(context)
                                        .textTheme
                                        .labelLarge!
                                        .copyWith(
                                          color: Theme.of(context)
                                              .colorScheme
                                              .onSurface,
                                        ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        )
                      : Container(),
                ],
              ),
            );
          },
        );
      },
    );
  }

  bool validateGroupInput() {
    if (groupNameController.text != '') {
      isGroupNameValid = true;
    } else {
      isGroupNameValid = false;
    }

    if (groupDescriptionController.text != '') {
      isGroupDescriptionValid = true;
    } else {
      isGroupDescriptionValid = false;
    }

    return isGroupNameValid && isGroupDescriptionValid;
  }

  void refreshGroupData() async {
    setState(() {
      _loading = true;
      plantsToday.clear();
      rulesToday.clear();
      groups = [];
    });

    final data = await groupService.getGroupsByHomeId(widget.home.id!);

    final factors = List<double>.generate(
      data.length,
      (_) => availableFactors[Random().nextInt(availableFactors.length)],
    );

    for (var i = 0; i < data.length; i++) {
      final group = data[i];
      group.plants = await plantService.getPlantsByGroupId(group.id!);

      for (var plant in group.plants!) {
        final rules = await plantCareRuleService.getRulesByPlantId(plant.id!);
        plant.plantCareRules = rules;
        plant.groupId = group.id;

        for (var rule in rules) {
          await getTasksForToday(plant, rule);
        }
      }
    }

    if (!mounted) return;

    setState(() {
      groups = data;
      tileFactors = factors;
      _loading = false;
    });
  }

  void loadPlantData(HomeGroup group) {
    plantService.getPlantsByGroupId(group.id!).then((data) {
      setState(() {
        group.plants = data;

        for (int i = 0; i < group.plants!.length; i++) {
          loadTaskData(group.plants![i]);
        }
      });
    });
  }

  void loadTaskData(Plant plant) {
    plantCareRuleService.getRulesByPlantId(plant.id!).then((data) {
      plant.plantCareRules = data;

      for (final rule in plant.plantCareRules!) {
        getTasksForToday(plant, rule);
      }
    });
  }

  Widget buildTasks(List<Plant> plantsToday) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        spacing: 8,
        children: [
          SizedBox(
            width: 16,
          ),
          _loading && rulesToday.isEmpty
              ? SizedBox(
                  height: 100,
                  width: 100,
                  child: CircularProgressIndicator(),
                )
              : rulesToday.isEmpty
                  ? SizedBox(
                      height: 100,
                      width: 100,
                      child: Center(
                        child: Icon(
                          Icons.check_circle_outline_rounded,
                          color: Theme.of(context).colorScheme.primary,
                          size: 64,
                        ),
                      ),
                    )
                  : Container(),
          for (int i = 0; i < plantsToday.length; i++)
            GestureDetector(
              onTap: () =>
                  Navigator.of(context).pushNamed('/taskoverview', arguments: {
                'plants': plantsToday,
                'rules': rulesToday,
                'homeId': widget.home.id!,
              }),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surfaceDim,
                  ),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      plantsToday[i].imageId != null
                          ? Image.memory(
                              plantsToday[i].image!,
                              fit: BoxFit.cover,
                            )
                          : Container(
                              color: Theme.of(context).colorScheme.onSurface,
                              child: Center(
                                child: Icon(
                                  Icons.image_not_supported_outlined,
                                  color: Theme.of(context)
                                      .colorScheme
                                      .onSurfaceVariant,
                                  size: 48,
                                ),
                              ),
                            ),
                      Align(
                        alignment: Alignment.bottomRight,
                        child: ClipRRect(
                          borderRadius: BorderRadiusGeometry.circular(8),
                          child: Container(
                            color: Theme.of(context)
                                .colorScheme
                                .surface
                                .withAlpha(150),
                            child: BackdropFilter(
                              filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Icon(
                                  PlantCareRule.getIconForRule(rulesToday[i]),
                                  size: 32,
                                  color: Theme.of(context).colorScheme.primary,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          SizedBox(
            width: 16,
          ),
        ],
      ),
    );
  }

  Widget buildActivityHistory() {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).pushNamed(
          '/homeactivityhistory',
          arguments: widget.home.id,
        );
      },
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 2),
        height: 50,
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surfaceDim,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Row(
          spacing: 8,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 16),
              child: Icon(
                Icons.history_rounded,
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
            Text('Activity history'),
            Expanded(
              child: Align(
                alignment: Alignment.centerRight,
                child: Padding(
                  padding: const EdgeInsets.only(right: 16),
                  child: Icon(
                    Icons.arrow_forward_ios_rounded,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  Future<void> getTasksForToday(Plant plant, PlantCareRule rule) async {
    final now = DateTime.now();

    final rrule = rule.cron.replaceFirst('RRULE:', '');
    final parts = rrule.split(';');
    final byday = parts
        .firstWhere((p) => p.startsWith('BYDAY='), orElse: () => 'BYDAY=')
        .substring('BYDAY='.length)
        .split(',')
        .where((d) => d.isNotEmpty)
        .toList();
    const Map<String, int> dayIndex = {
      'MO': 0,
      'TU': 1,
      'WE': 2,
      'TH': 3,
      'FR': 4,
      'SA': 5,
      'SU': 6,
    };
    final todayIdx = now.weekday - 1;
    if (!byday.map((d) => dayIndex[d]!).contains(todayIdx)) return;

    final interval = int.parse(
      parts
          .firstWhere(
            (p) => p.startsWith('INTERVAL='),
            orElse: () => 'INTERVAL=1',
          )
          .split('=')[1],
    );
    if (interval > 1) {
      final daysSince = now.difference(rule.timestamp).inDays;
      if ((daysSince ~/ 7) % interval != 0) return;
    }

    final dones = await doneService.getAllDones(rule.id!);
    final doneToday = dones.any((d) {
      final c = d.completedAt!;
      return c.year == now.year && c.month == now.month && c.day == now.day;
    });
    if (doneToday) return;

    setState(() {
      plantsToday.add(plant);
      rulesToday.add(rule);
    });
  }
}
