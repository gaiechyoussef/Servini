import 'package:flutter/material.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/generated/l10n.dart';

class FiltreSectionMobileSport extends StatelessWidget {
  final String title;
  final VoidCallback onTap;
  final Widget? trailing;
  final TextStyle? titleStyle;

  const FiltreSectionMobileSport({
    super.key,
    required this.title,
    required this.onTap,
    this.trailing,
    this.titleStyle,
  });

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          color: AppColors.transparentColor,
          child: Row(
            children: [
              Text(
                title,
                style: titleStyle ?? Theme.of(context).textTheme.bodySmall,
              ),
              if (trailing != null) ...[
                const Spacer(),
                trailing!,
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class FiltreHeaderMobileSport extends StatelessWidget {
  final VoidCallback onReset;
  final TextStyle? titleStyle;

  const FiltreHeaderMobileSport({
    super.key,
    required this.onReset,
    this.titleStyle,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          Localized.of(context).filter,
          style: titleStyle ?? Theme.of(context).textTheme.bodySmall,
        ),
        const Spacer(),
        GestureDetector(
          onTap: onReset,
          child: Text(
            Localized.of(context).reset,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.redC71026,
                ),
          ),
        ),
      ],
    );
  }
}

