import 'package:flutter/material.dart';
import 'package:srp/config/colors/app_colors.dart';

class RadioOptionWidget extends StatefulWidget {
  final String option;
  final bool initiallySelected;
  final ValueChanged<bool>? onChanged;

  const RadioOptionWidget({
    super.key,
    required this.option,
    this.initiallySelected = false,
    this.onChanged,
  });

  @override
  State<RadioOptionWidget> createState() => _RadioOptionWidgetState();
}

class _RadioOptionWidgetState extends State<RadioOptionWidget> {
  late bool _selected;

  @override
  void initState() {
    super.initState();
    _selected = widget.initiallySelected;
  }

  @override
  void didUpdateWidget(covariant RadioOptionWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.initiallySelected != widget.initiallySelected) {
      setState(() {
        _selected = widget.initiallySelected;
      });
    }
  }

  void _toggle() {
    if (_selected) {
      return;
    }

    setState(() {
      _selected = true;
    });
    widget.onChanged?.call(true);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _toggle,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 18,
            height: 18,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: _selected ? AppColors.green0B8A00 : AppColors.greyD0D0D0,
                width: 2,
              ),
            ),
            child: Center(
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                width: _selected ? 10 : 0,
                height: _selected ? 10 : 0,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.green0B8A00,
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Text(widget.option, style: Theme.of(context).textTheme.displayMedium),
        ],
      ),
    );
  }
}
