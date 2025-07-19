import 'dart:io';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:frontend/models/plant.dart';
import 'package:frontend/widgets/custom_scaffold_widget.dart';

class PlantOverview extends StatefulWidget {
  const PlantOverview({super.key});

  @override
  State<PlantOverview> createState() => _PlantOverviewState();
}

class _PlantOverviewState extends State<PlantOverview>
    with SingleTickerProviderStateMixin {
  late Plant plant;
  late AnimationController _ctrl;
  late Animation<Offset> _firstSlide;
  late Animation<Offset> _secondSlide;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );

    _firstSlide = Tween<Offset>(
      begin: Offset(0, 1),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _ctrl,
        curve: Interval(0.5, 0.9, curve: Curves.easeOut),
      ),
    );

    _secondSlide = Tween<Offset>(
      begin: Offset(0, 1),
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
  void didChangeDependencies() {
    super.didChangeDependencies();
    plant = ModalRoute.of(context)!.settings.arguments as Plant;
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = ColorScheme.of(context);
    return CustomScaffoldWidget(
      useBlur: true,
      padding: EdgeInsets.zero,
      children: [
        SingleChildScrollView(
          child: Stack(
            children: [
              Container(
                height: 800,
                color: colorScheme.surfaceDim,
                child: plant.imageId == null || plant.imageId == ''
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
                        tag: plant.imageId!,
                        child: Image.memory(plant.image!, fit: BoxFit.cover),
                      ),
              ),
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: SlideTransition(
                  position: _firstSlide,
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 64),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(32),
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
                                          borderRadius:
                                              BorderRadius.circular(24),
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
                                                child: Icon(
                                                    Icons.move_down_rounded),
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
                                                child: Icon(
                                                    Icons.mode_edit_rounded),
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
                                            plant.name,
                                            style: Theme.of(context)
                                                .textTheme
                                                .headlineMedium!
                                                .copyWith(
                                                    fontFamily: 'BigCaslon'),
                                          ),
                                          Text(
                                            plant.scientificName,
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
                                            plant.description!,
                                            style: Theme.of(context)
                                                .textTheme
                                                .labelSmall,
                                          )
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
                ),
              ),
              Positioned(
                top: 700,
                left: 0,
                right: 0,
                child: SlideTransition(
                  position: _secondSlide,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(32),
                    child: Container(
                      height: 200,
                      color: colorScheme.surfaceDim,
                      child: Padding(padding: EdgeInsetsGeometry.all(8)),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
