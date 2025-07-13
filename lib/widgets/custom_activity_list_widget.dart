import 'package:flutter/material.dart';

class CustomActivityListWidget extends StatefulWidget {
  final String plantName;
  const CustomActivityListWidget({super.key, required this.plantName});

  @override
  State<CustomActivityListWidget> createState() =>
      _CustomActivityListWidgetState();
}

class _CustomActivityListWidgetState extends State<CustomActivityListWidget> {
  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return SizedBox(
      height: 75,
      width: double.infinity,
      child: Row(
        children: [
          Icon(
            Icons.image,
            color: colorScheme.onSurface,
            size: 64,
          ),
          Container(
            padding: EdgeInsets.only(left: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text(
                    widget.plantName,
                    style: TextStyle(fontSize: 16),
                  ),
                ),
                Row(
                  children: [
                    Icon(
                      Icons.water_drop_outlined,
                      color: colorScheme.secondary,
                    ),
                    Text(
                      DateTime.timestamp().toString(),
                    ),
                  ],
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
