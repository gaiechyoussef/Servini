import 'package:flutter/material.dart';

class SpinningWheelAnimation extends StatefulWidget {
  final List<Widget> options;
  final Duration duration;
  final double itemExtent;
  final int initialIndex;

  const SpinningWheelAnimation({
    super.key,
    required this.options,
    required this.duration,
    this.initialIndex = 0,
    this.itemExtent = 50,
  });

  @override
  State<SpinningWheelAnimation> createState() => _SpinningWheelAnimationState();
}

class _SpinningWheelAnimationState extends State<SpinningWheelAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;
  late Animation<double> animation;
  late FixedExtentScrollController scrollController;
  late List<Widget> options;
  bool _isInitialized = false;

  @override
  void initState() {
    super.initState();
    options = widget.options;

    scrollController =
        FixedExtentScrollController(initialItem: widget.initialIndex);

    controller = AnimationController(
      duration: widget.duration,
      vsync: this,
    );

    animation = Tween<double>(
      begin: 0,
      end: options.length.toDouble() * 2,
    ).animate(
      CurvedAnimation(
        parent: controller,
        curve: Curves.linear,
      ),
    );

    animation.addListener(() {
      if (_isInitialized && scrollController.hasClients) {
        try {
          scrollController.jumpTo(animation.value * widget.itemExtent);
        } catch (e) {
          scrollController.jumpTo(0);
        }
      }
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _isInitialized = true;
        controller.repeat();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: widget.itemExtent * 3,
      child: AnimatedBuilder(
        animation: animation,
        builder: (context, child) {
          return ListWheelScrollView.useDelegate(
            controller: scrollController,
            physics: const NeverScrollableScrollPhysics(),
            itemExtent: widget.itemExtent,
            perspective: 0.002,
            diameterRatio: 1.5,
            squeeze: 1.0,
            childDelegate: ListWheelChildBuilderDelegate(
              builder: (context, index) {
                final effectiveIndex = index % options.length;
                final currentPosition = animation.value % options.length;
                final distanceFromCenter =
                    (currentPosition - effectiveIndex).abs();

                double opacity = 1.0;
                double scale = 1.0;

                if (distanceFromCenter > 0.5) {
                  opacity = (1.5 - distanceFromCenter).clamp(0.3, 1.0);
                  scale = (1.2 - distanceFromCenter * 0.3).clamp(0.7, 1.0);
                }

                return Center(
                  child: AnimatedOpacity(
                    duration: const Duration(milliseconds: 100),
                    opacity: opacity,
                    child: Transform.scale(
                      scale: scale,
                      child: options[effectiveIndex],
                    ),
                  ),
                );
              },
              childCount: options.length * 100,
            ),
          );
        },
      ),
    );
  }

  @override
  void dispose() {
    controller.dispose();
    scrollController.dispose();
    super.dispose();
  }
}
