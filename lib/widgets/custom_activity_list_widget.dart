import 'package:flutter/material.dart';
import 'package:frontend/models/account.dart';
import 'package:frontend/models/plant.dart';
import 'package:frontend/models/plant_care_done.dart';
import 'package:frontend/models/plant_care_rule.dart';
import 'package:frontend/services/account_service.dart';
import 'package:frontend/services/api_client.dart';
import 'package:intl/intl.dart';

class CustomActivityListWidget extends StatefulWidget {
  final Plant plant;
  final PlantCareDone done;
  const CustomActivityListWidget({
    super.key,
    required this.plant,
    required this.done,
  });

  @override
  State<CustomActivityListWidget> createState() =>
      _CustomActivityListWidgetState();
}

class _CustomActivityListWidgetState extends State<CustomActivityListWidget> {
  late final AccountService accountService;
  Account? account;

  @override
  void initState() {
    accountService = AccountService(ApiClient('http://10.0.2.2:8080/api'));
    super.initState();
    getAccountForId(widget.done.details!.split(';')[1]);
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return SizedBox(
      height: 100,
      width: double.infinity,
      child: Row(
        children: [
          widget.plant.imageId == null
              ? Icon(
                  Icons.image,
                  color: colorScheme.onSurface,
                  size: 64,
                )
              : SizedBox(
                  height: 100,
                  width: 100,
                  child: Image.memory(
                    widget.plant.image!,
                    fit: BoxFit.cover,
                  ),
                ),
          Container(
            padding: EdgeInsets.only(left: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text(
                    widget.plant.name,
                    style: TextStyle(fontSize: 16),
                  ),
                ),
                Row(
                  children: [
                    Icon(
                      PlantCareRule.getIconForRuleType(
                        widget.done.details!.split(';')[0],
                      ),
                      color: colorScheme.secondary,
                    ),
                    Text(
                      DateFormat('EEEE, d MMMM y HH:mm:ss').format(
                        widget.done.completedAt!,
                      ),
                    ),
                  ],
                ),
                Expanded(child: Container()),
                account != null
                    ? Container(
                        height: 32,
                        width: 32,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          color: Theme.of(context).colorScheme.primary,
                        ),
                        child: Center(
                          child: Text(
                            account!.publicName![0],
                            style: Theme.of(context)
                                .textTheme
                                .labelSmall!
                                .copyWith(
                                  color:
                                      Theme.of(context).colorScheme.onPrimary,
                                ),
                          ),
                        ),
                      )
                    : Container(),
              ],
            ),
          )
        ],
      ),
    );
  }

  Future<void> getAccountForId(String id) async {
    final acc = await accountService.getAccountById(id);
    if (!mounted) return;
    setState(() {
      account = acc;
    });
  }
}
