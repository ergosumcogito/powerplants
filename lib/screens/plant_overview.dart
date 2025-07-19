import 'dart:io';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:frontend/models/plant.dart';
import 'package:frontend/models/plant_care_rule.dart';
import 'package:frontend/services/api_client.dart';
import 'package:frontend/services/plant_care_rule_service.dart';
import 'package:frontend/widgets/custom_scaffold_widget.dart';

class PlantOverview extends StatefulWidget {
  final Plant plant;
  const PlantOverview({super.key, required this.plant});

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

  @override
  void initState() {
    super.initState();
    plantCareRuleService =
        PlantCareRuleService(ApiClient('http://10.0.2.2:8080/api'));
    loadPlantCareData();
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
                                              Icons.info_outline_rounded,
                                              size: 24,
                                            ),
                                            Text('Plant Statistics'),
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
                                            child: Center(
                                              child:
                                                  Icon(Icons.move_down_rounded),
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
                                            child: Center(
                                              child:
                                                  Icon(Icons.mode_edit_rounded),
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
                                            child: Center(
                                              child: Icon(
                                                Icons.delete_forever_rounded,
                                                color: colorScheme.onPrimary,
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
    // return CustomScaffoldWidget(
    //   useBlur: true,
    //   padding: EdgeInsets.zero,
    //   children: [
    //     SingleChildScrollView(
    //       child: SizedBox(
    //         height: screenHeight,
    //         child: Stack(
    //           children: [
    //             Positioned.fill(
    //               child: Container(
    //                 color: colorScheme.surfaceDim,
    //                 child: widget.plant.imageId == null ||
    //                         widget.plant.imageId == ''
    //                     ? Container(
    //                         width: double.infinity,
    //                         color: colorScheme.primary,
    //                         child: Padding(
    //                           padding: const EdgeInsets.only(bottom: 256),
    //                           child: Icon(
    //                             Icons.image_not_supported_outlined,
    //                             size: 48,
    //                             color: colorScheme.onSurfaceVariant,
    //                           ),
    //                         ),
    //                       )
    //                     : Hero(
    //                         tag: widget.plant.imageId!,
    //                         child: Image.memory(widget.plant.image!,
    //                             fit: BoxFit.cover),
    //                       ),
    //               ),
    //             ),
    //             Positioned(
    //               bottom: 0,
    //               left: 0,
    //               right: 0,
    //               child: SlideTransition(
    //                 position: _firstSlide,
    //                 child: Padding(
    //                   padding: const EdgeInsets.only(bottom: 256),
    //                   child: ClipRRect(
    //                     borderRadius: BorderRadius.circular(32),
    //                     child: Padding(
    //                       padding: EdgeInsets.only(bottom: 32),
    //                       child: Container(
    //                         color: colorScheme.surface.withAlpha(150),
    //                         child: BackdropFilter(
    //                           filter: ImageFilter.blur(
    //                             sigmaX: 10,
    //                             sigmaY: 10,
    //                           ),
    //                           child: Padding(
    //                             padding: EdgeInsetsGeometry.all(24),
    //                             child: Column(
    //                               children: [
    //                                 Row(
    //                                   mainAxisAlignment:
    //                                       MainAxisAlignment.spaceBetween,
    //                                   children: [
    //                                     Container(
    //                                       height: 48,
    //                                       decoration: BoxDecoration(
    //                                         color: colorScheme.surface,
    //                                         borderRadius:
    //                                             BorderRadius.circular(24),
    //                                       ),
    //                                       child: Padding(
    //                                         padding: const EdgeInsets.symmetric(
    //                                           horizontal: 16,
    //                                         ),
    //                                         child: Row(
    //                                           crossAxisAlignment:
    //                                               CrossAxisAlignment.center,
    //                                           spacing: 8,
    //                                           children: [
    //                                             Icon(
    //                                               Icons.info_outline_rounded,
    //                                               size: 24,
    //                                             ),
    //                                             Text('Plant Statistics'),
    //                                           ],
    //                                         ),
    //                                       ),
    //                                     ),
    //                                     Expanded(
    //                                       child: Row(
    //                                         spacing: 8,
    //                                         mainAxisAlignment:
    //                                             MainAxisAlignment.end,
    //                                         children: [
    //                                           Container(
    //                                             height: 48,
    //                                             width: 48,
    //                                             decoration: BoxDecoration(
    //                                               color: colorScheme.surface,
    //                                               borderRadius:
    //                                                   BorderRadius.circular(24),
    //                                             ),
    //                                             child: Center(
    //                                               child: Icon(
    //                                                   Icons.move_down_rounded),
    //                                             ),
    //                                           ),
    //                                           Container(
    //                                             height: 48,
    //                                             width: 48,
    //                                             decoration: BoxDecoration(
    //                                               color: colorScheme.surface,
    //                                               borderRadius:
    //                                                   BorderRadius.circular(24),
    //                                             ),
    //                                             child: Center(
    //                                               child: Icon(
    //                                                   Icons.mode_edit_rounded),
    //                                             ),
    //                                           ),
    //                                           Container(
    //                                             height: 48,
    //                                             width: 48,
    //                                             decoration: BoxDecoration(
    //                                               color: colorScheme.error,
    //                                               borderRadius:
    //                                                   BorderRadius.circular(24),
    //                                             ),
    //                                             child: Center(
    //                                               child: Icon(
    //                                                 Icons
    //                                                     .delete_forever_rounded,
    //                                                 color:
    //                                                     colorScheme.onPrimary,
    //                                               ),
    //                                             ),
    //                                           ),
    //                                         ],
    //                                       ),
    //                                     ),
    //                                   ],
    //                                 ),
    //                                 SizedBox(
    //                                   height: 16,
    //                                 ),
    //                                 Container(
    //                                   width: double.infinity,
    //                                   decoration: BoxDecoration(
    //                                     borderRadius: BorderRadius.circular(24),
    //                                     color: colorScheme.surface,
    //                                   ),
    //                                   child: Padding(
    //                                     padding: EdgeInsetsGeometry.all(16),
    //                                     child: Column(
    //                                       crossAxisAlignment:
    //                                           CrossAxisAlignment.start,
    //                                       mainAxisAlignment:
    //                                           MainAxisAlignment.start,
    //                                       children: [
    //                                         Text(
    //                                           widget.plant.name,
    //                                           style: Theme.of(context)
    //                                               .textTheme
    //                                               .headlineMedium!
    //                                               .copyWith(
    //                                                   fontFamily: 'BigCaslon'),
    //                                         ),
    //                                         Text(
    //                                           widget.plant.scientificName,
    //                                           style: Theme.of(context)
    //                                               .textTheme
    //                                               .bodyLarge!
    //                                               .copyWith(
    //                                                   color:
    //                                                       colorScheme.primary),
    //                                         ),
    //                                         SizedBox(
    //                                           height: 20,
    //                                         ),
    //                                         Text(
    //                                           widget.plant.description!,
    //                                           style: Theme.of(context)
    //                                               .textTheme
    //                                               .labelSmall,
    //                                         )
    //                                       ],
    //                                     ),
    //                                   ),
    //                                 )
    //                               ],
    //                             ),
    //                           ),
    //                         ),
    //                       ),
    //                     ),
    //                   ),
    //                 ),
    //               ),
    //             ),
    //             Positioned(
    //               top: screenHeight - 300,
    //               left: 0,
    //               right: 0,
    //               bottom: 0,
    //               child: SlideTransition(
    //                 position: _secondSlide,
    //                 child: ClipRRect(
    //                   borderRadius: BorderRadius.circular(32),
    //                   child: Container(
    //                     color: colorScheme.surfaceDim,
    //                     child: Padding(
    //                       padding: EdgeInsetsGeometry.all(24),
    //                       child: SizedBox.expand(
    //                         child: widget.plant.plantCareRules != null
    //                             ? Column(
    //                                 children: [
    //                                   for (int i = 0;
    //                                       i <
    //                                           widget
    //                                               .plant.plantCareRules!.length;
    //                                       i++)
    //                                     displayCareRulesEditable(i),
    //                                   //This is for Overflow test purposes only, will be removed shortly
    //                                   for (int i = 0;
    //                                       i <
    //                                           widget
    //                                               .plant.plantCareRules!.length;
    //                                       i++)
    //                                     displayCareRulesEditable(i),
    //                                 ],
    //                               )
    //                             : Container(),
    //                       ),
    //                     ),
    //                   ),
    //                 ),
    //               ),
    //             ),
    //           ],
    //         ),
    //       ),
    //     ),
    //   ],
    // );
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
                            // widget.plant.plantCareRules!.removeAt(index);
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
}
