import 'package:flutter/material.dart';
import 'package:frontend/l10n/app_localizations.dart';
import 'package:frontend/models/plant.dart';
import 'package:frontend/models/plant_care_rule.dart';
import 'package:frontend/services/api_client.dart';
import 'package:frontend/services/plant_care_rule_service.dart';
import 'package:frontend/widgets/custom_input_widget.dart';
import 'package:frontend/widgets/custom_label_widget.dart';

class CareRuleUI {
  static Future<PlantCareRule?> showAddRuleDialog(
    Plant plant,
    context,
  ) async {
    final careRules = [];
    final ruleTypes = [
      (type: 'Water', icon: Icons.water_drop_outlined, label: 'Amount'),
      (type: 'Prune', icon: Icons.cut_rounded, label: 'Amount'),
      (type: 'Light', icon: Icons.wb_sunny_outlined, label: 'Duration'),
      (type: 'Custom', icon: Icons.auto_awesome_rounded, label: 'Description'),
    ];
    int? selectedRuleTypeIndex = 0;
    final pruneAmount = [
      'A little',
      'More',
      'A Lot',
    ];
    String? selectedPruneAmount = 'A little';
    final weekDays = ['Mo', 'Tu', 'We', 'Th', 'Fr', 'Sa', 'Su'];
    Set<int> selectedDays = {};
    int weekInterval = 1;

    final TextEditingController careRuleNameController =
        TextEditingController();
    final TextEditingController careRuleInstructionController =
        TextEditingController();
    final TextEditingController careRuleWaterAmountController =
        TextEditingController();
    final TextEditingController careRuleDescriptionController =
        TextEditingController();
    final TextEditingController careRuleDurationController =
        TextEditingController();

    bool careRuleNameValid = true;
    bool careRuleInstructionValid = true;
    bool careRuleDataValid = true;
    bool careRuleScheduleValid = true;

    late final PlantCareRuleService plantCareRuleService;

    final colorScheme = Theme.of(context).colorScheme;

    int getRuleTypeIndexByType(PlantCareRule rule) {
      if (rule is WaterRule) {
        return ruleTypes.indexWhere((r) => r.type == 'Water');
      } else if (rule is PruningRule) {
        return ruleTypes.indexWhere((r) => r.type == 'Prune');
      } else if (rule is SunlightRule) {
        return ruleTypes.indexWhere((r) => r.type == 'Light');
      } else if (rule is CustomRule) {
        return ruleTypes.indexWhere((r) => r.type == 'Custom');
      }

      return 0;
    }

    String getCron() {
      if (selectedDays.isEmpty) {
        throw StateError('You must pick at least one weekday');
      }

      const day = {
        0: 'MO',
        1: 'TU',
        2: 'WE',
        3: 'TH',
        4: 'FR',
        5: 'SA',
        6: 'SU',
      };

      final days = selectedDays.map((d) => day[d]!).toList()..sort();
      final byDay = days.join(',');
      final intervalPart = weekInterval > 1 ? ';INTERVAL=$weekInterval' : '';
      final cron = 'RRULE:FREQ=WEEKLY$intervalPart;BYDAY=$byDay';
      print(cron);

      return cron;
    }

    bool validateCareRuleData(String data) {
      if (careRuleNameController.text.trim().isEmpty) {
        careRuleNameValid = false;
      } else {
        careRuleNameValid = true;
      }

      if (careRuleInstructionController.text.trim().isEmpty) {
        careRuleInstructionValid = false;
      } else {
        careRuleInstructionValid = true;
      }

      if (careRuleInstructionController.text.trim().isEmpty) {
        careRuleInstructionValid = false;
      } else {
        careRuleInstructionValid = true;
      }

      if (data.trim().isEmpty) {
        careRuleDataValid = false;
      } else {
        careRuleDataValid = true;
      }

      if (selectedDays.isEmpty) {
        careRuleScheduleValid = false;
      } else {
        careRuleScheduleValid = true;
      }

      return true;
    }

    return showModalBottomSheet<PlantCareRule>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: colorScheme.surface,
                borderRadius: BorderRadius.circular(25),
              ),
              child: Padding(
                padding: const EdgeInsets.all(25),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Type',
                      style: TextStyle(
                        fontFamily: 'Manrope',
                        fontSize: 16,
                      ),
                    ),
                    Container(
                      margin: EdgeInsets.only(bottom: 24, top: 4),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(15),
                        child: Container(
                          width: double.infinity,
                          height: 50,
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: colorScheme.secondary,
                              width: 2,
                            ),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Row(
                            children: List.generate(4, (index) {
                              final isSelected = selectedRuleTypeIndex == index;
                              return Expanded(
                                child: GestureDetector(
                                  onTap: () => setState(() {
                                    selectedRuleTypeIndex = index;
                                  }),
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: isSelected
                                          ? colorScheme.secondary
                                          : Colors.transparent,
                                      border: Border(
                                        left: index > 0
                                            ? BorderSide(
                                                color: colorScheme.secondary,
                                                width: 2,
                                              )
                                            : BorderSide.none,
                                      ),
                                    ),
                                    child: Center(
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceEvenly,
                                        children: [
                                          Icon(
                                            ruleTypes[index].icon,
                                            color: isSelected
                                                ? colorScheme.surface
                                                : colorScheme.secondary,
                                          ),
                                          Text(
                                            ruleTypes[index].type,
                                            style: TextStyle(
                                              color: isSelected
                                                  ? colorScheme.surface
                                                  : colorScheme.secondary,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            }),
                          ),
                        ),
                      ),
                    ),
                    CustomInputWidget(
                      controller: careRuleNameController,
                      label: AppLocalizations.of(context)
                          ?.add_plant_care_schedule_name,
                      isValid: careRuleNameValid,
                      hint: 'Enter name...',
                      isRequired: true,
                    ),
                    CustomInputWidget(
                      controller: careRuleInstructionController,
                      label: AppLocalizations.of(context)
                          ?.add_plant_care_schedule_instruction,
                      isValid: careRuleInstructionValid,
                      hint: 'Enter instruction...',
                      isRequired: true,
                    ),
                    StatefulBuilder(
                      builder: (context, setState) {
                        switch (ruleTypes[selectedRuleTypeIndex!].type) {
                          case 'Prune':
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CustomLabelWidget(
                                  label:
                                      '${ruleTypes[selectedRuleTypeIndex!].label}*',
                                ),
                                Container(
                                  height: 40,
                                  width: double.infinity,
                                  margin: EdgeInsets.only(
                                    bottom: 24,
                                    top: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: colorScheme.surfaceDim,
                                    borderRadius: BorderRadius.circular(10),
                                    border: !careRuleDataValid
                                        ? Border.all(
                                            strokeAlign:
                                                BorderSide.strokeAlignOutside,
                                            width: 2,
                                            color: Colors.red.shade200,
                                          )
                                        : Border.all(
                                            width: 0,
                                            color: Colors.transparent),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 8,
                                    ),
                                    child: DropdownButtonHideUnderline(
                                      child: DropdownButton<String>(
                                        dropdownColor: colorScheme.surfaceDim,
                                        borderRadius: BorderRadius.circular(10),
                                        elevation: 0,
                                        isExpanded: true,
                                        value: selectedPruneAmount,
                                        hint: Text(
                                          AppLocalizations.of(context)!
                                              .add_plant_scientific_name_hint,
                                          style: TextStyle(
                                            fontFamily: 'Manrope',
                                            fontSize: 14,
                                          ),
                                        ),
                                        icon: Icon(Icons.arrow_drop_down,
                                            color: Colors.grey),
                                        items: pruneAmount.map((instr) {
                                          return DropdownMenuItem<String>(
                                            value: instr,
                                            child: Text(
                                              instr,
                                              style: TextStyle(
                                                fontFamily: 'Manrope',
                                                fontSize: 14,
                                              ),
                                            ),
                                          );
                                        }).toList(),
                                        onChanged: (newVal) {
                                          setState(() {
                                            selectedPruneAmount = newVal;
                                          });
                                        },
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            );
                          case 'Light':
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CustomLabelWidget(
                                  label:
                                      '${ruleTypes[selectedRuleTypeIndex!].label}*',
                                ),
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      height: 40,
                                      width: 150,
                                      margin: EdgeInsets.only(
                                        bottom: 24,
                                        top: 4,
                                      ),
                                      decoration: BoxDecoration(
                                        color: colorScheme.surfaceDim,
                                        borderRadius: BorderRadius.only(
                                          topLeft: Radius.circular(10),
                                          bottomLeft: Radius.circular(10),
                                        ),
                                        border: !careRuleDataValid
                                            ? Border.all(
                                                strokeAlign: BorderSide
                                                    .strokeAlignOutside,
                                                width: 2,
                                                color: Colors.red.shade200,
                                              )
                                            : Border.all(
                                                width: 0,
                                                color: Colors.transparent),
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 12,
                                          vertical: 8,
                                        ),
                                        child: TextField(
                                          controller:
                                              careRuleDurationController,
                                          style: TextStyle(
                                            fontSize: 14,
                                          ),
                                          keyboardType: TextInputType.number,
                                          decoration: InputDecoration(
                                            isCollapsed: true,
                                            border: InputBorder.none,
                                            hintText: AppLocalizations.of(
                                                    context)!
                                                .add_plant_scientific_name_hint,
                                            hintStyle: TextStyle(
                                              fontFamily: 'Manrope',
                                              fontSize: 14,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    Container(
                                      height: 40,
                                      width: 128,
                                      margin: EdgeInsets.only(
                                        bottom: 24,
                                        top: 4,
                                        right: 64,
                                      ),
                                      decoration: BoxDecoration(
                                        color: colorScheme.surface,
                                        borderRadius: BorderRadius.only(
                                          topRight: Radius.circular(10),
                                          bottomRight: Radius.circular(10),
                                        ),
                                        border: Border.all(
                                          color: colorScheme.surfaceDim,
                                        ),
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 12,
                                          vertical: 8,
                                        ),
                                        child: Center(
                                          child: Text(
                                            '${AppLocalizations.of(context)?.add_plant_care_schedule_minutes}',
                                            style: TextStyle(
                                              fontFamily: 'Manrope',
                                              fontSize: 16,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            );
                          case 'Custom':
                            return CustomInputWidget(
                              controller: careRuleDescriptionController,
                              label: ruleTypes[selectedRuleTypeIndex!].label,
                              isValid: careRuleDataValid,
                              hint: AppLocalizations.of(context)!
                                  .add_plant_description_hint,
                              isRequired: true,
                              isTextArea: true,
                            );
                          case 'Water':
                          default:
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CustomLabelWidget(
                                  label:
                                      '${ruleTypes[selectedRuleTypeIndex!].label}*',
                                ),
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      height: 40,
                                      width: 150,
                                      margin: EdgeInsets.only(
                                        bottom: 24,
                                        top: 4,
                                      ),
                                      decoration: BoxDecoration(
                                        color: colorScheme.surfaceDim,
                                        borderRadius: BorderRadius.only(
                                          topLeft: Radius.circular(10),
                                          bottomLeft: Radius.circular(10),
                                        ),
                                        border: !careRuleDataValid
                                            ? Border.all(
                                                strokeAlign: BorderSide
                                                    .strokeAlignOutside,
                                                width: 2,
                                                color: Colors.red.shade200,
                                              )
                                            : Border.all(
                                                width: 0,
                                                color: Colors.transparent),
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 12,
                                          vertical: 8,
                                        ),
                                        child: TextField(
                                          controller:
                                              careRuleWaterAmountController,
                                          style: TextStyle(
                                            fontSize: 14,
                                          ),
                                          decoration: InputDecoration(
                                            isCollapsed: true,
                                            border: InputBorder.none,
                                            hintText: AppLocalizations.of(
                                                    context)!
                                                .add_plant_scientific_name_hint,
                                            hintStyle: TextStyle(
                                              fontFamily: 'Manrope',
                                              fontSize: 14,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    Container(
                                      height: 40,
                                      width: 64,
                                      margin: EdgeInsets.only(
                                        bottom: 24,
                                        top: 4,
                                        right: 64,
                                      ),
                                      decoration: BoxDecoration(
                                        color: colorScheme.surface,
                                        borderRadius: BorderRadius.only(
                                          topRight: Radius.circular(10),
                                          bottomRight: Radius.circular(10),
                                        ),
                                        border: Border.all(
                                          color: colorScheme.surfaceDim,
                                        ),
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 12,
                                          vertical: 8,
                                        ),
                                        child: Center(
                                          child: Text(
                                            'ml',
                                            style: TextStyle(
                                              fontFamily: 'Manrope',
                                              fontSize: 16,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            );
                        }
                      },
                    ),
                    Text(
                      '${AppLocalizations.of(context)?.add_plant_care_schedule_schedule}*',
                      style: TextStyle(
                        fontFamily: 'Manrope',
                        fontSize: 16,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 8, bottom: 24),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: List.generate(weekDays.length, (index) {
                          final selected = selectedDays.contains(index);
                          return GestureDetector(
                            onTap: () {
                              setState(() {
                                if (selected) {
                                  selectedDays.remove(index);
                                } else {
                                  selectedDays.add(index);
                                }
                              });
                            },
                            child: Container(
                              width: 50,
                              height: 75,
                              decoration: BoxDecoration(
                                color: selected
                                    ? colorScheme.secondary
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(15),
                                border: Border.all(
                                  color: selected
                                      ? colorScheme.secondary
                                      : colorScheme.primary,
                                  width: 1,
                                ),
                              ),
                              alignment: Alignment.topCenter,
                              child: Padding(
                                padding: const EdgeInsets.only(top: 8.0),
                                child: Text(
                                  weekDays[index],
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: selected
                                        ? colorScheme.surface
                                        : colorScheme.primary,
                                  ),
                                ),
                              ),
                            ),
                          );
                        }),
                      ),
                    ),
                    Text(
                      '${AppLocalizations.of(context)?.add_plant_care_schedule_repeat}',
                      style: TextStyle(
                        fontFamily: 'Manrope',
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(height: 8),
                    Container(
                      height: 40,
                      width: 200,
                      margin: EdgeInsets.only(bottom: 24),
                      padding: EdgeInsets.symmetric(horizontal: 8),
                      decoration: BoxDecoration(
                        color: colorScheme.surfaceDim,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                if (weekInterval > 1) {
                                  weekInterval--;
                                }
                              });
                            },
                            child: Icon(Icons.remove, size: 20),
                          ),
                          Text(
                            '$weekInterval ${weekInterval > 1 ? '${AppLocalizations.of(context)?.add_plant_care_schedule_weeks}' : '${AppLocalizations.of(context)?.add_plant_care_schedule_week}'}',
                            style: TextStyle(
                              fontFamily: 'Manrope',
                              fontSize: 14,
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                if (weekInterval < 52) {
                                  weekInterval++;
                                }
                              });
                            },
                            child: Icon(Icons.add, size: 20),
                          ),
                        ],
                      ),
                    ),
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: Center(
                        child: GestureDetector(
                          onTap: () => setState(() {
                            String? data;
                            PlantCareRule? plantCareRule;

                            switch (ruleTypes[selectedRuleTypeIndex!].type) {
                              case 'Prune':
                                data = selectedPruneAmount;
                                plantCareRule = PruningRule(
                                    publicName: careRuleNameController.text,
                                    enabled: true,
                                    cron: getCron(),
                                    instructions:
                                        careRuleInstructionController.text,
                                    amount: data!);
                                break;

                              case 'Light':
                                data = careRuleDurationController.text;
                                plantCareRule = SunlightRule(
                                    publicName: careRuleNameController.text,
                                    enabled: true,
                                    cron: getCron(),
                                    instructions:
                                        careRuleInstructionController.text,
                                    duration: int.parse(data!));
                                break;

                              case 'Custom':
                                data = careRuleDescriptionController.text;
                                plantCareRule = CustomRule(
                                    publicName: careRuleNameController.text,
                                    enabled: true,
                                    cron: getCron(),
                                    instructions:
                                        careRuleInstructionController.text,
                                    customInstructions: data!);
                                break;

                              case 'Water':
                              default:
                                data = careRuleWaterAmountController.text;
                                plantCareRule = WaterRule(
                                    publicName: careRuleNameController.text,
                                    enabled: true,
                                    cron: getCron(),
                                    instructions:
                                        careRuleInstructionController.text,
                                    amount: int.parse(data!));
                                break;
                            }

                            setState(() {
                              validateCareRuleData(data!);
                            });

                            if (!careRuleNameValid ||
                                !careRuleInstructionValid ||
                                !careRuleDataValid ||
                                !careRuleScheduleValid) {
                              return;
                            }

                            final daysCopy = Set<int>.from(selectedDays);

                            careRules.add(plantCareRule);

                            careRuleNameController.text = '';
                            careRuleInstructionController.text = '';
                            careRuleWaterAmountController.text = '';
                            careRuleDescriptionController.text = '';
                            careRuleDurationController.text = '';
                            selectedDays.clear();
                            weekInterval = 1;
                            selectedRuleTypeIndex = 0;

                            Navigator.of(context).pop(plantCareRule);
                          }),
                          child: Container(
                            margin: EdgeInsets.only(top: 8, bottom: 36),
                            width: 350,
                            height: 50,
                            decoration: BoxDecoration(
                              color: colorScheme.primary,
                              borderRadius: BorderRadius.circular(25),
                            ),
                            child: Center(
                              child: Text(
                                AppLocalizations.of(context)!.save,
                                style: TextStyle(
                                  color: colorScheme.surface,
                                  fontSize: 16,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
