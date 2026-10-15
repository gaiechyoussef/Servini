import 'package:flutter/material.dart';
import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/enums/snack_bar_type.dart';

class CustomSnackbarWidget extends StatefulWidget {
  const CustomSnackbarWidget({
    required this.message,
    required this.onClose,
    required this.type,
    required this.isCloseDisabled,
    super.key,
  });
  final SnackBarType type;
  final String? message;
  final VoidCallback onClose;
  final bool isCloseDisabled;

  @override
  State<CustomSnackbarWidget> createState() => _CustomSnackbarWidgetState();
}

class _CustomSnackbarWidgetState extends State<CustomSnackbarWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _curvedAnimation;
  static const Duration duration = Duration(milliseconds: 500);

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: duration,
      vsync: this,
    );
    _curvedAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  final Tween<Offset> _slideUpTween = Tween<Offset>(
      begin: const Offset(0.0, -3.0), end: const Offset(0.0, 0.0));
  final Tween<double> _fadeOutTween = Tween<double>(begin: 1.0, end: 0.0);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => widget.onClose(),
      child: Builder(
        builder: (BuildContext context) {
          return DualTransitionBuilder(
            animation: _curvedAnimation,
            forwardBuilder: (BuildContext context, Animation<double> animation,
                Widget? child) {
              final Animation<Offset> slideUpAnimation =
                  animation.drive(_slideUpTween);
              return SlideTransition(
                position: slideUpAnimation,
                child: child,
              );
            },
            reverseBuilder: (BuildContext context, Animation<double> animation,
                Widget? child) {
              final Animation<double> fadeOutAnimation =
                  animation.drive(_fadeOutTween);
              return FadeTransition(
                opacity: fadeOutAnimation,
                child: child,
              );
            },
            child: Dismissible(
              key: UniqueKey(),
              direction: DismissDirection.vertical,
              onDismissed: (_) {
                widget.onClose();
              },
              child: Container(
                padding:
                    const EdgeInsets.symmetric(vertical: 12, horizontal: 24),
                decoration: BoxDecoration(
                  color: widget.type.getColor(),
                  borderRadius: AppBorderRadius.mediumBorderRadius,
                ),
                child: Row(
                  children: <Widget>[
                    Expanded(
                      child: Text(
                        widget.message ??
                            'Something went wrong, please try again',
                        style: const TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.w600,
                        ),
                        maxLines: 2,
                      ),
                    ),
                    if (widget.isCloseDisabled == false)
                      const Padding(
                        padding: EdgeInsets.only(left: 8.0),
                        child: Icon(
                          Icons.close,
                          color: Colors.black,
                          size: 20,
                        ),
                      ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
