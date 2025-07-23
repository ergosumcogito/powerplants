import 'package:flutter/material.dart';

class CustomButtonWidget extends StatefulWidget {
  final VoidCallback onTap;
  final String text;
  final bool isPrimaryType;
  const CustomButtonWidget({
    super.key,
    required this.text,
    required this.onTap,
    this.isPrimaryType = true,
  });

  @override
  State<CustomButtonWidget> createState() => _CustomButtonWidgetState();
}

class _CustomButtonWidgetState extends State<CustomButtonWidget> {
  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Center(
        child: GestureDetector(
          onTap: widget.onTap,
          child: Container(
            margin: EdgeInsets.only(top: 8, bottom: 8),
            width: 350,
            height: 50,
            decoration: BoxDecoration(
              color: widget.isPrimaryType
                  ? Theme.of(context).colorScheme.primary
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(25),
              border: widget.isPrimaryType
                  ? null
                  : Border.all(color: Theme.of(context).colorScheme.onSurface),
            ),
            child: Center(
              child: Text(
                widget.text,
                style: Theme.of(context).textTheme.labelLarge!.copyWith(
                      color: widget.isPrimaryType
                          ? Theme.of(context).colorScheme.onPrimary
                          : Theme.of(context).colorScheme.onSurface,
                    ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
