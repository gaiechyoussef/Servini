import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:srp/app/main_app/presentation/bloc/main_app_bloc.dart';
import 'package:srp/app/main_app/presentation/bloc/main_app_event.dart';
import 'package:srp/app/main_app/presentation/bloc/main_app_state.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/consts.dart';
import 'package:srp/app/main_app/presentation/widgets/connectivity_overlay.dart';
import 'package:srp/config/principal_functions.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:srp/config/theme/light_theme/app_light_theme.dart';
import 'package:srp/config/theme/dark_theme/app_dark_theme.dart';
import 'package:srp/core/routes/routes.dart';
import 'package:srp/generated/l10n.dart';
import 'package:srp/injection_container.dart';
import 'dart:math';

void main() async {
  await setupApp();
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isTablet = constraints.maxWidth > 600;
        final designSize =
            isTablet ? const Size(1440, 960) : const Size(428.0, 926.0);
        return ScreenUtilInit(
          designSize: designSize,
          minTextAdapt: true,
          builder: (BuildContext context, child) {
            return MultiBlocProvider(
              providers: [
                BlocProvider<MainAppBloc>(
                  create: (context) {
                    final bloc = sl<MainAppBloc>();
                    bloc.add(InitAppLocalEvent(context));
                    bloc.add(StartConnectivityCheckEvent());
                    return bloc;
                  },
                ),
              ],
              child: BlocBuilder<MainAppBloc, MainAppState>(
                builder: (context, state) {
                  return MaterialApp.router(
                    theme: state.isDarkMode
                        ? AppDarkTheme.darkTheme
                        : AppLightTheme.lightTheme,
                    debugShowCheckedModeBanner: false,
                    locale: state.appLocale,
                    supportedLocales: Localized.delegate.supportedLocales,
                    localizationsDelegates: const [
                      Localized.delegate,
                      GlobalMaterialLocalizations.delegate,
                      GlobalWidgetsLocalizations.delegate,
                      GlobalCupertinoLocalizations.delegate,
                    ],
                    routerConfig: AppRouter.router,
                    builder: EasyLoading.init(
                      builder: (context, child) {
                        return Stack(
                          children: [
                            GestureDetector(
                              onTap: () => FocusScope.of(context).unfocus(),
                              child: ThemeTransitionWrapper(
                                isDarkMode: state.isDarkMode,
                                child: child!,
                              ),
                            ),
                            ConnectivityOverlay(
                              isConnected: state.isConnected,
                            ),
                          ],
                        );
                      },
                    ),
                  );
                },
              ),
            );
          },
        );
      },
    );
  }
}

class ThemeTransitionWrapper extends StatefulWidget {
  final bool isDarkMode;
  final Widget child;

  const ThemeTransitionWrapper({
    Key? key,
    required this.isDarkMode,
    required this.child,
  }) : super(key: key);

  @override
  State<ThemeTransitionWrapper> createState() => _ThemeTransitionWrapperState();
}

class _ThemeTransitionWrapperState extends State<ThemeTransitionWrapper>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  bool _isAnimating = false;
  Color _overlayColor = Colors.transparent;

  @override
  void initState() {
    super.initState();
    _overlayColor = widget.isDarkMode ? Colors.black : Colors.white;

    _controller = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _animation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeInOut,
      ),
    );

    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        Future.delayed(const Duration(milliseconds: 100), () {
          if (mounted) {
            setState(() {
              _isAnimating = false;
            });
          }
        });
      }
    });
  }

  @override
  void didUpdateWidget(ThemeTransitionWrapper oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isDarkMode != widget.isDarkMode) {
      setState(() {
        _isAnimating = true;
        // Use NEW theme color (what we're transitioning TO)
        _overlayColor = widget.isDarkMode ? Colors.black : Colors.white;
      });
      _controller.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        widget.child,
        if (_isAnimating)
          AnimatedBuilder(
            animation: _animation,
            builder: (context, child) {
              return IgnorePointer(
                child: SizedBox.expand(
                  child: CustomPaint(
                    painter: CircularRevealPainter(
                      color: _overlayColor,
                      revealPercent: _animation.value,
                    ),
                  ),
                ),
              );
            },
          ),
      ],
    );
  }
}

class CircularRevealPainter extends CustomPainter {
  final Color color;
  final double revealPercent;

  CircularRevealPainter({
    required this.color,
    required this.revealPercent,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (size.width == 0 || size.height == 0) return;

    // Start point: top-left corner (0, 0)
    const startPoint = Offset(0, 0);

    // End point: bottom-right corner
    final endPoint = Offset(size.width, size.height);

    // Calculate distance from top-left to bottom-right
    final maxDistance = sqrt(pow(endPoint.dx - startPoint.dx, 2) +
        pow(endPoint.dy - startPoint.dy, 2));

    // Current radius based on animation progress
    final radius = maxDistance * revealPercent;

    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    // Save the canvas state
    canvas.saveLayer(Rect.fromLTWH(0, 0, size.width, size.height), Paint());

    // Draw the full screen color
    canvas.drawRect(
      Rect.fromLTWH(0, 0, size.width, size.height),
      paint,
    );

    // Cut out a circle (revealing content underneath)
    final clearPaint = Paint()
      ..color = Colors.transparent
      ..blendMode = BlendMode.clear;

    canvas.drawCircle(startPoint, radius, clearPaint);

    // Restore canvas
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CircularRevealPainter oldDelegate) {
    return color != oldDelegate.color ||
        revealPercent != oldDelegate.revealPercent;
  }
}
