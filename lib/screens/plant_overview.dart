import 'dart:io';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:frontend/l10n/app_localizations.dart';
import 'package:frontend/models/home.dart';
import 'package:frontend/models/home_group.dart';
import 'package:frontend/models/plant.dart';
import 'package:frontend/models/plant_care_rule.dart';
import 'package:frontend/services/api_client.dart';
import 'package:frontend/services/home_group_service.dart';
import 'package:frontend/services/plant_care_rule_service.dart';
import 'package:frontend/services/plant_service.dart';
import 'package:frontend/util/care_rule_ui.dart';
import 'package:frontend/widgets/custom_button_widget.dart';
import 'package:frontend/widgets/custom_input_widget.dart';
import 'package:frontend/widgets/custom_scaffold_widget.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';

class PlantOverview extends StatefulWidget {
  final Plant plant;
  final Home home;
  const PlantOverview({super.key, required this.plant, required this.home});

  @override
  State<PlantOverview> createState() => _PlantOverviewState();
}

class _PlantOverviewState extends State<PlantOverview>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<Offset> _firstSlide;
  late Animation<Offset> _secondSlide;
  late final PlantCareRuleService plantCareRuleService;
  final weekDays = ['Mo', 'Tu', 'We', 'Th', 'Fr', 'Sa', 'Su'];

  final TextEditingController plantNameController = TextEditingController();
  final TextEditingController plantScientificNameController =
      TextEditingController();
  final TextEditingController plantDescriptionController =
      TextEditingController();
  final TextEditingController careRuleNameController = TextEditingController();
  final TextEditingController careRuleInstructionController =
      TextEditingController();
  final TextEditingController careRuleWaterAmountController =
      TextEditingController();
  final TextEditingController careRuleDescriptionController =
      TextEditingController();
  final TextEditingController careRuleDurationController =
      TextEditingController();

  bool plantNameValid = true;
  bool plantScientificNameValid = true;
  bool careRulesValid = true;
  bool careRuleNameValid = true;
  bool careRuleInstructionValid = true;
  bool careRuleDataValid = true;
  bool careRuleScheduleValid = true;

  HomeGroup? currentGroup;
  List<HomeGroup> groups = [];
  late final HomeGroupService groupService;
  late final PlantService plantService;
  int? selectedGroupIndex;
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
    plantCareRuleService =
        PlantCareRuleService(ApiClient('http://10.0.2.2:8080/api'));
    groupService = HomeGroupService(ApiClient('http://10.0.2.2:8080/api'));
    plantService = PlantService(ApiClient('http://10.0.2.2:8080/api'));
    loadPlantCareData();
    loadGroupData();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );

    _firstSlide = Tween<Offset>(
      begin: Offset(0, 2),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _ctrl,
        curve: Interval(0.5, 0.9, curve: Curves.easeOut),
      ),
    );

    _secondSlide = Tween<Offset>(
      begin: Offset(0, 2),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _ctrl,
        curve: Interval(0.75, 1.0, curve: Curves.easeOut),
      ),
    );

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _ctrl.forward();
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = ColorScheme.of(context);
    return CustomScaffoldWidget(
      useBlur: true,
      useScrolling: true,
      color: colorScheme.surfaceDim,
      padding: EdgeInsets.zero,
      children: [
        Stack(
          children: [
            Container(
              height: 800,
              color: colorScheme.surfaceDim,
              child: widget.plant.imageId == null || widget.plant.imageId == ''
                  ? Container(
                      width: double.infinity,
                      color: colorScheme.primary,
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 256),
                        child: Icon(
                          Icons.image_not_supported_outlined,
                          size: 48,
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    )
                  : Hero(
                      tag: widget.plant.imageId!,
                      child:
                          Image.memory(widget.plant.image!, fit: BoxFit.cover),
                    ),
            ),
            Column(
              children: [
                SizedBox(
                  height: 450,
                ),
                SlideTransition(
                  position: _firstSlide,
                  child: ClipRRect(
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(32),
                      topRight: Radius.circular(32),
                    ),
                    child: Padding(
                      padding: EdgeInsets.only(bottom: 32),
                      child: Container(
                        color: colorScheme.surface.withAlpha(150),
                        child: BackdropFilter(
                          filter: ImageFilter.blur(
                            sigmaX: 10,
                            sigmaY: 10,
                          ),
                          child: Padding(
                            padding: EdgeInsetsGeometry.all(24),
                            child: Column(
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Container(
                                      height: 48,
                                      decoration: BoxDecoration(
                                        color: colorScheme.surface,
                                        borderRadius: BorderRadius.circular(24),
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 16,
                                        ),
                                        child: Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          spacing: 8,
                                          children: [
                                            Icon(
                                              Icons.grid_view_rounded,
                                              size: 24,
                                              color: Theme.of(context)
                                                  .colorScheme
                                                  .onSurface,
                                            ),
                                            Text(
                                              // getGroupById(
                                              currentGroup != null
                                                  ? currentGroup!.publicName
                                                  : '',
                                              // ).publicName,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: Row(
                                        spacing: 8,
                                        mainAxisAlignment:
                                            MainAxisAlignment.end,
                                        children: [
                                          Container(
                                            height: 48,
                                            width: 48,
                                            decoration: BoxDecoration(
                                              color: colorScheme.surface,
                                              borderRadius:
                                                  BorderRadius.circular(24),
                                            ),
                                            child: GestureDetector(
                                              onTap: () => handleChangeImage(),
                                              child: Center(
                                                child: Icon(
                                                  Icons.image_search_rounded,
                                                  color: Theme.of(context)
                                                      .colorScheme
                                                      .onSurface,
                                                ),
                                              ),
                                            ),
                                          ),
                                          Container(
                                            height: 48,
                                            width: 48,
                                            decoration: BoxDecoration(
                                              color: colorScheme.surface,
                                              borderRadius:
                                                  BorderRadius.circular(24),
                                            ),
                                            child: GestureDetector(
                                              onTap: () async {
                                                final newPlant =
                                                    await handleEditPlantData();

                                                if (newPlant == null) return;

                                                await plantService.updatePlant(
                                                  widget.plant.groupId!,
                                                  widget.plant.id!,
                                                  newPlant,
                                                  imageFile,
                                                );
                                                Navigator.of(context)
                                                    .pushReplacementNamed(
                                                  '/plantoverview',
                                                  arguments: {
                                                    'plant': newPlant,
                                                    'home': widget.home
                                                  },
                                                );
                                              },
                                              child: Center(
                                                child: Icon(
                                                  Icons.mode_edit_rounded,
                                                  color: Theme.of(context)
                                                      .colorScheme
                                                      .onSurface,
                                                ),
                                              ),
                                            ),
                                          ),
                                          Container(
                                            height: 48,
                                            width: 48,
                                            decoration: BoxDecoration(
                                              color: colorScheme.error,
                                              borderRadius:
                                                  BorderRadius.circular(24),
                                            ),
                                            child: GestureDetector(
                                              onTap: () => handleDeletePlant(),
                                              child: Center(
                                                child: Icon(
                                                  Icons.delete_forever_rounded,
                                                  color: colorScheme.onPrimary,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  height: 16,
                                ),
                                Container(
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(24),
                                    color: colorScheme.surface,
                                  ),
                                  child: Padding(
                                    padding: EdgeInsetsGeometry.all(16),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        Text(
                                          widget.plant.name,
                                          style: Theme.of(context)
                                              .textTheme
                                              .headlineMedium!
                                              .copyWith(
                                                  fontFamily: 'BigCaslon'),
                                        ),
                                        Text(
                                          widget.plant.scientificName,
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodyLarge!
                                              .copyWith(
                                                  color: colorScheme.primary),
                                        ),
                                        SizedBox(
                                          height: 20,
                                        ),
                                        Text(
                                          widget.plant.description!,
                                          style: Theme.of(context)
                                              .textTheme
                                              .labelSmall,
                                        ),
                                      ],
                                    ),
                                  ),
                                )
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Transform.translate(
                  offset: Offset(0, -32),
                  child: SlideTransition(
                    position: _secondSlide,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(32),
                      child: Container(
                        color: colorScheme.surfaceDim,
                        child: ConstrainedBox(
                          constraints: BoxConstraints(
                              minHeight: 200, minWidth: double.infinity),
                          child: Padding(
                            padding: EdgeInsetsGeometry.all(24),
                            child: widget.plant.plantCareRules != null
                                ? Column(
                                    children: [
                                      for (int i = 0;
                                          i <
                                              widget
                                                  .plant.plantCareRules!.length;
                                          i++)
                                        displayCareRulesEditable(i),
                                      Padding(
                                        padding: const EdgeInsets.symmetric(
                                          vertical: 4.0,
                                        ),
                                        child: GestureDetector(
                                          onTap: () async {
                                            final newRule = await CareRuleUI
                                                .showAddRuleDialog(
                                              widget.plant,
                                              context,
                                            );

                                            if (newRule != null) {
                                              plantCareRuleService
                                                  .createRule(
                                                      widget.plant.id!, newRule)
                                                  .then((value) {
                                                Navigator.of(context)
                                                    .pushReplacementNamed(
                                                  '/plantoverview',
                                                  arguments: {
                                                    'plant': widget.plant,
                                                    'home': widget.home
                                                  },
                                                );
                                              });
                                            }
                                          },
                                          child: Container(
                                            width: double.infinity,
                                            height: 50,
                                            decoration: BoxDecoration(
                                              color: colorScheme.surfaceDim,
                                              border: Border.all(
                                                color: colorScheme.onSurface,
                                                width: 2,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(15),
                                            ),
                                            child: Icon(
                                              Icons.add,
                                              size: 32,
                                              color: colorScheme.onSurface,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  )
                                : Container(),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }

  void loadPlantCareData() {
    plantCareRuleService.getRulesByPlantId(widget.plant.id!).then((data) {
      setState(() {
        widget.plant.plantCareRules = data;
      });
    });
  }

  Widget displayCareRulesEditable(final index) {
    final rule = widget.plant.plantCareRules![index];
    final rrule = rule.cron.replaceFirst('RRULE:', '');
    final List<String> parts = rrule.split(';');

    final bydayPart = parts.firstWhere(
      (p) => p.startsWith('BYDAY='),
      orElse: () => 'BYDAY=',
    );
    final dayCodes =
        bydayPart.split('=')[1].split(',').where((d) => d.isNotEmpty).toList();
    const dayToIndex = {
      'MO': 0,
      'TU': 1,
      'WE': 2,
      'TH': 3,
      'FR': 4,
      'SA': 5,
      'SU': 6,
    };
    final indices = dayCodes.map((code) => dayToIndex[code]!).toList()..sort();
    final scheduledDays = indices.map((d) => weekDays[d]).join(', ');

    final intervalPart = parts.firstWhere(
      (p) => p.startsWith('INTERVAL='),
      orElse: () => 'INTERVAL=1',
    );
    final interval = int.parse(intervalPart.split('=')[1]);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Container(
          width: double.infinity,
          height: 150,
          decoration: BoxDecoration(
            border: Border.all(
              color: Theme.of(context).colorScheme.primary,
              width: 2,
            ),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            children: [
              Expanded(
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            PlantCareRule.getIconForRule(
                              widget.plant.plantCareRules![index],
                            ),
                            color: Theme.of(context).colorScheme.primary,
                          ),
                          Text(
                            widget.plant.plantCareRules![index].publicName,
                            style: TextStyle(
                              color: Theme.of(context).colorScheme.primary,
                              fontFamily: 'Manrope',
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                      Expanded(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Text(
                                widget
                                    .plant.plantCareRules![index].instructions,
                                overflow: TextOverflow.ellipsis,
                                maxLines: 1,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: Text(
                          '$scheduledDays – every $interval week${interval > 1 ? 's' : ''}',
                          style: TextStyle(
                            fontFamily: 'Manrope',
                            fontSize: 14,
                          ),
                        ),
                      ),
                      // Text(
                      //   DateFormat.MMMEd()
                      //       .add_Hm()
                      //       .format(careRules[index].timestamp),
                      //   style: TextStyle(
                      //     fontSize: 11,
                      //   ),
                      // ),
                    ],
                  ),
                ),
              ),
              SizedBox(
                width: 64,
                child: Column(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.only(
                              topRight: Radius.circular(14),
                            ),
                            color: Theme.of(context).colorScheme.surfaceDim,
                          ),
                          width: double.infinity,
                          child: Icon(
                            Icons.edit_outlined,
                            color: Theme.of(context).colorScheme.primary,
                            size: 24,
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            handleDeleteCareRule(
                                widget.plant.plantCareRules![index]);
                          });
                        },
                        child: Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.only(
                              bottomRight: Radius.circular(14),
                            ),
                            color: Colors.red.shade300,
                          ),
                          child: Icon(
                            Icons.delete_forever_outlined,
                            color: Theme.of(context).colorScheme.surface,
                            size: 24,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void handleChangeImage() {
    _pickImage(ImageSource.gallery).then((value) async {
      widget.plant.image = await imageFile!.readAsBytes();
      plantService
          .updatePlant(
        widget.plant.groupId!,
        widget.plant.id!,
        widget.plant,
        imageFile,
      )
          .then(
        (value) {
          Navigator.of(context).pop();
          Navigator.of(context).pushReplacementNamed(
            '/plantoverview',
            arguments: {'plant': widget.plant, 'home': widget.home},
          );
        },
      );
    });
  }

  Future<Plant?> handleEditPlantData() {
    final rootContext = context;

    return showModalBottomSheet<Plant>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Theme.of(context).colorScheme.surface,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            if (groups.isEmpty) {
              groupService.getGroupsByHomeId(widget.home.id!).then((data) {
                setState(() {
                  groups = data;
                  for (int i = 0; i < groups.length; i++) {
                    if (widget.plant.groupId == groups[i].id) {
                      selectedGroupIndex = i;
                    }
                  }
                });
              });
            }
            final colorScheme = Theme.of(context).colorScheme;
            return Padding(
              padding:
                  EdgeInsetsGeometry.symmetric(horizontal: 24, vertical: 32),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomInputWidget(
                    controller: plantNameController,
                    isRequired: true,
                    isValid: plantNameValid,
                    label: 'Plant Name',
                    value: widget.plant.name,
                  ), //Public Name
                  CustomInputWidget(
                    controller: plantScientificNameController,
                    isRequired: true,
                    isValid: plantScientificNameValid,
                    label: 'Scientific Name',
                    value: widget.plant.scientificName,
                  ), //Scientific Name
                  Text(
                    'Group*',
                    style: TextStyle(
                      fontSize: 20,
                    ),
                  ),
                  Container(
                    margin: EdgeInsets.only(bottom: 24, top: 4),
                    height: 50,
                    width: double.infinity,
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        spacing: 8,
                        children: List.generate(groups.length, (index) {
                          final isSelected = selectedGroupIndex == index;
                          return ChoiceChip(
                            label: Text(
                              groups[index].publicName,
                              style: TextStyle(
                                fontSize: 14,
                                color: isSelected
                                    ? colorScheme.onPrimary
                                    : colorScheme.secondary,
                              ),
                            ),
                            selected: isSelected,
                            shape: StadiumBorder(
                              side: BorderSide(
                                color: !isSelected
                                    ? colorScheme.surfaceDim
                                    : colorScheme.secondary,
                              ),
                            ),
                            backgroundColor: colorScheme.surface,
                            selectedColor: colorScheme.secondary,
                            checkmarkColor: colorScheme.surface,
                            onSelected: (selected) {
                              setState(() {
                                selectedGroupIndex = selected ? index : null;
                              });
                            },
                            showCheckmark: false,
                          );
                        }),
                      ),
                    ),
                  ),
                  CustomInputWidget(
                    controller: plantDescriptionController,
                    isRequired: false,
                    isValid: true,
                    isTextArea: true,
                    label: 'Description',
                    value: widget.plant.description ?? '',
                  ),

                  CustomButtonWidget(
                    text: AppLocalizations.of(context)!.save,
                    onTap: () async {
                      final newPlant = Plant(
                        groupId: groups[selectedGroupIndex!].id,
                        name: plantNameController.text,
                        scientificName: plantScientificNameController.text,
                        description: plantDescriptionController.text,
                        id: widget.plant.id,
                        imageId: widget.plant.imageId,
                      );
                      newPlant.image = widget.plant.image;

                      if (imageFile == null && widget.plant.image != null) {
                        final dir = await getTemporaryDirectory();
                        final file =
                            File('${dir.path}/${widget.plant.imageId}');

                        imageFile = await file.writeAsBytes(
                          widget.plant.image!,
                          flush: true,
                        );
                      }
                      Navigator.of(context).pop(newPlant);
                    },
                  )
                ],
              ),
            );
          },
        );
      },
    );
  }

  void handleDeletePlant() {
    showModalBottomSheet(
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
                    'Warning',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  SizedBox(
                    height: 32,
                  ),
                  Text(
                    'Are you sure you want to delete this plant? This is irreversable!',
                  ),
                  SizedBox(
                    height: 64,
                  ),
                  CustomButtonWidget(
                    text: 'Delete',
                    onTap: () {
                      plantService
                          .deletePlant(
                        widget.plant.groupId!,
                        widget.plant.id!,
                      )
                          .then((value) {
                        Navigator.of(context).pop();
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

  Future<void> loadGroupData() async {
    groupService.getGroupsByHomeId(widget.home.id!).then((data) {
      if (!mounted) return;
      setState(() {
        groups = data;
        for (int i = 0; i < groups.length; i++) {
          if (widget.plant.groupId == groups[i].id) {
            selectedGroupIndex = i;
            currentGroup = groups[i];
          }
        }
      });
    });
  }

  void handleDeleteCareRule(PlantCareRule plantCareRule) {
    showModalBottomSheet(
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
                    'Warning',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  SizedBox(
                    height: 32,
                  ),
                  Text(
                    'Are you sure you want to delete this care rule? This is irreversable!',
                  ),
                  SizedBox(
                    height: 64,
                  ),
                  CustomButtonWidget(
                    text: 'Delete',
                    onTap: () {
                      plantCareRuleService
                          .deleteRule(
                        widget.plant.id!,
                        plantCareRule.id!,
                      )
                          .then((value) {
                        Navigator.of(context).pop();
                        Navigator.of(context).pushReplacementNamed(
                          '/plantoverview',
                          arguments: {
                            'plant': widget.plant,
                            'home': widget.home
                          },
                        );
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
}
