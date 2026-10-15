import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:srp/app/features/auth/presentation/widgets/mobile/mobile_new_password_view.dart';
import 'package:srp/app/features/auth/presentation/widgets/mobile/mobile_signin.dart';
import 'package:srp/app/features/auth/presentation/widgets/mobile/mobile_verify_otp_view.dart';
import 'package:srp/app/features/auth/presentation/widgets/tablet/mobile_signup.dart';
import 'package:srp/app/features/business_onboarding/presentation/view/business_onboarding_flow.dart';
import 'package:srp/app/features/catalog/domain/catalog_entity.dart';
import 'package:srp/app/features/catalog/domain/category_entity.dart';
import 'package:srp/app/features/catalog/view/mobile/mobile_catalog_main_view.dart';
import 'package:srp/app/features/catalog/view/mobile/mobile_catalog_settings_view.dart';
import 'package:srp/app/features/catalog/view/mobile/mobile_category_details_view.dart';
import 'package:srp/app/features/catalog/view/mobile/mobile_item_details_view.dart';
import 'package:srp/app/features/catalog/view/mobile/mobile_selected_catalog_details_view.dart';
import 'package:srp/app/features/catalog/view/mobile/mobile_update_item_details_view.dart';
import 'package:srp/app/features/hr/presentation/view/mobile/mobile_hr_main_view.dart';
import 'package:srp/app/features/on_boaring/view/app_on_boarding_view.dart';
import 'package:srp/app/features/pos/presentation/view/tablet/pos_main_view.dart';
import 'package:srp/app/features/settings/view/settings_screen.dart';
import 'package:srp/app/features/settings/view/widgets/tablet/zone_management_view.dart';
import 'package:srp/app/features/splash/presentation/splash_screen.dart';
import 'package:srp/app/features/welcome/view/welcome_view.dart';
import 'package:srp/app/main_app/presentation/screen/main_manager_screen.dart';
import 'package:srp/config/consts.dart';

import '../../app/features/auth/presentation/view/auth_view.dart';

class AppRouter {
  AppRouter._();
  static const String splashScreenPath = "/";
  static const String onBoardingViewScreenPath = '/onBoardingViewScreenPath';
  static const String authViewScreenPath = '/authViewScreenPath';
  static const String mobileSigninScreenPath = '/mobileSigninScreenPath';
  static const String mobileSignupScreenPath = '/mobileSignupScreenPath';
  static const String mobileForgotPasswordScreenPath =
      '/mobileForgorPasswordScreenPath';
  static const String verifyRegistrationOtpScreenPath =
      '/verifyRegistrationOtpScreenPath';
  static const String mobileNewPasswordViewScreenPath =
      '/mobileNewPasswordViewScreenPath';
  static const String welcomeScreenPath = '/welcomeScreenPath';
  static const String tableManagementScreenPath = '/tableManagementScreenPath';
  static const String settingsScreenViewScreenPath =
      '/settingsScreenViewScreenPath';
  static const String businessOnboardingFlowScreenPath =
      '/businessOnboardingFlowScreenPath';
  static const String mainManagerScreenPath = '/mainManagerScreenPath';
  static const String mainLayoutScreenPath = '/mainLayout';
  static const String mobileHrMainScreenPath = '/mobileHrMainScreenPath';
  static const String posScreenPath = '/posScreenPath';
  static const String transactionScreenPath = '/transactionScreenPath';

  static const String mobileCatalogMainScreenPath =
      '/mobileCatalogMainScreenPath';
  static const String mobileSelectedCatalogDetailsView =
      '/mobileSelectedCatalogDetailsView';
  static const String mobileCategoryDetailsViewScreenPath =
      '/mobileCategoryDetailsViewScreenPath';
  static const String mobileItemDetailsViewScreenPath =
      '/mobileItemDetailsViewScreenPath';
  static const String mobileUpdateItemDetailsViewScreenPath =
      '/mobileUpdateItemDetailsViewScreenPath';
  static const String mobileCatalogSettingsViewScreenPath =
      '/mobileCatalogSettingsViewScreenPath';
  static const String tabletAddExtraViewScreenPath =
      '/tabletAddExtraViewScreenPath';
  static const String tabletAddTechnicalSheetViewScreenPath =
      '/tabletAddTechnicalSheetViewScreenPath';
  static final GoRouter router = GoRouter(
    navigatorKey: navigatorKey,
    routes: [
      GoRoute(
        path: splashScreenPath,
        name: "/",
        pageBuilder: (BuildContext context, GoRouterState state) {
          return CustomTransitionPage(
            key: state.pageKey,
            child: const SplashScreen(),
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) {
              const begin = Offset(1.0, 0.0);
              const end = Offset.zero;
              const curve = Curves.easeInOut;
              var tween = Tween<Offset>(begin: begin, end: end)
                  .chain(CurveTween(curve: curve));
              var offsetAnimation = animation.drive(tween);
              return SlideTransition(
                position: offsetAnimation,
                child: child,
              );
            },
          );
        },
      ),
      GoRoute(
        path: mainManagerScreenPath,
        name: "/mainManagerScreenPath",
        pageBuilder: (BuildContext context, GoRouterState state) {
          return CustomTransitionPage(
            key: state.pageKey,
            child: MainLayout(),
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) {
              const begin = Offset(1.0, 0.0);
              const end = Offset.zero;
              const curve = Curves.easeInOut;
              var tween = Tween<Offset>(begin: begin, end: end)
                  .chain(CurveTween(curve: curve));
              var offsetAnimation = animation.drive(tween);
              return SlideTransition(
                position: offsetAnimation,
                child: child,
              );
            },
          );
        },
      ),
      GoRoute(
        path: onBoardingViewScreenPath,
        name: "/onBoardingViewScreenPath",
        pageBuilder: (BuildContext context, GoRouterState state) {
          return CustomTransitionPage(
            key: state.pageKey,
            child: const AppOnBoardingView(),
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) {
              const begin = Offset(1.0, 0.0);
              const end = Offset.zero;
              const curve = Curves.easeInOut;
              var tween = Tween<Offset>(begin: begin, end: end)
                  .chain(CurveTween(curve: curve));

              var offsetAnimation = animation.drive(tween);

              return SlideTransition(
                position: offsetAnimation,
                child: child,
              );
            },
          );
        },
      ),
      GoRoute(
        path: authViewScreenPath,
        name: "/authViewScreenPath",
        pageBuilder: (BuildContext context, GoRouterState state) {
          return CustomTransitionPage(
            key: state.pageKey,
            child: const AuthView(),
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) {
              const begin = Offset(1.0, 0.0);
              const end = Offset.zero;
              const curve = Curves.easeInOut;
              var tween = Tween<Offset>(begin: begin, end: end)
                  .chain(CurveTween(curve: curve));

              var offsetAnimation = animation.drive(tween);

              return SlideTransition(
                position: offsetAnimation,
                child: child,
              );
            },
          );
        },
      ),
      GoRoute(
        path: mobileSigninScreenPath,
        name: "/mobileSigninScreenPath",
        pageBuilder: (BuildContext context, GoRouterState state) {
          return CustomTransitionPage(
            key: state.pageKey,
            child: const MobileSignin(),
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) {
              const begin = Offset(1.0, 0.0);
              const end = Offset.zero;
              const curve = Curves.easeInOut;
              var tween = Tween<Offset>(begin: begin, end: end)
                  .chain(CurveTween(curve: curve));

              var offsetAnimation = animation.drive(tween);

              return SlideTransition(
                position: offsetAnimation,
                child: child,
              );
            },
          );
        },
      ),
      GoRoute(
        path: mobileSignupScreenPath,
        name: "/mobileSignupScreenPath",
        pageBuilder: (BuildContext context, GoRouterState state) {
          return CustomTransitionPage(
            key: state.pageKey,
            child: const MobileSignup(),
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) {
              const begin = Offset(1.0, 0.0);
              const end = Offset.zero;
              const curve = Curves.easeInOut;
              var tween = Tween<Offset>(begin: begin, end: end)
                  .chain(CurveTween(curve: curve));

              var offsetAnimation = animation.drive(tween);

              return SlideTransition(
                position: offsetAnimation,
                child: child,
              );
            },
          );
        },
      ),
      GoRoute(
        path: businessOnboardingFlowScreenPath,
        name: "/businessOnboardingFlowScreenPath",
        pageBuilder: (BuildContext context, GoRouterState state) {
          return CustomTransitionPage(
            key: state.pageKey,
            child: const BusinessOnboardingFlow(),
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) {
              const begin = Offset(1.0, 0.0);
              const end = Offset.zero;
              const curve = Curves.easeInOut;
              var tween = Tween<Offset>(begin: begin, end: end)
                  .chain(CurveTween(curve: curve));

              var offsetAnimation = animation.drive(tween);

              return SlideTransition(
                position: offsetAnimation,
                child: child,
              );
            },
          );
        },
      ),
      GoRoute(
        path: verifyRegistrationOtpScreenPath,
        name: "/verifyRegistrationOtpScreenPath",
        pageBuilder: (BuildContext context, GoRouterState state) {
          return CustomTransitionPage(
            key: state.pageKey,
            child: MobileVerifyOtpView(
              emailAddress: state.extra as String,
            ),
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) {
              const begin = Offset(1.0, 0.0);
              const end = Offset.zero;
              const curve = Curves.easeInOut;
              var tween = Tween<Offset>(begin: begin, end: end)
                  .chain(CurveTween(curve: curve));

              var offsetAnimation = animation.drive(tween);

              return SlideTransition(
                position: offsetAnimation,
                child: child,
              );
            },
          );
        },
      ),
      GoRoute(
        path: mobileNewPasswordViewScreenPath,
        name: "/mobileNewPasswordViewScreenPath",
        pageBuilder: (BuildContext context, GoRouterState state) {
          return CustomTransitionPage(
            key: state.pageKey,
            child: const MobileNewPasswordView(),
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) {
              const begin = Offset(1.0, 0.0);
              const end = Offset.zero;
              const curve = Curves.easeInOut;
              var tween = Tween<Offset>(begin: begin, end: end).chain(
                CurveTween(curve: curve),
              );
              var offsetAnimation = animation.drive(tween);
              return SlideTransition(
                position: offsetAnimation,
                child: child,
              );
            },
          );
        },
      ),
      GoRoute(
        path: welcomeScreenPath,
        name: "/welcomeScreenPath",
        pageBuilder: (BuildContext context, GoRouterState state) {
          return CustomTransitionPage(
            key: state.pageKey,
            child: const WelcomeView(),
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) {
              const begin = Offset(1.0, 0.0);
              const end = Offset.zero;
              const curve = Curves.easeInOut;
              var tween = Tween<Offset>(begin: begin, end: end)
                  .chain(CurveTween(curve: curve));

              var offsetAnimation = animation.drive(tween);

              return SlideTransition(
                position: offsetAnimation,
                child: child,
              );
            },
          );
        },
      ),
      GoRoute(
        path: tableManagementScreenPath,
        name: "/tableManagementScreenPath",
        pageBuilder: (BuildContext context, GoRouterState state) {
          return CustomTransitionPage(
            key: state.pageKey,
            child: const ZoneManagementView(),
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) {
              const begin = Offset(1.0, 0.0);
              const end = Offset.zero;
              const curve = Curves.easeInOut;
              var tween = Tween<Offset>(begin: begin, end: end)
                  .chain(CurveTween(curve: curve));

              var offsetAnimation = animation.drive(tween);

              return SlideTransition(
                position: offsetAnimation,
                child: child,
              );
            },
          );
        },
      ),
      GoRoute(
        path: settingsScreenViewScreenPath,
        name: "/settingsScreenViewScreenPath",
        pageBuilder: (BuildContext context, GoRouterState state) {
          return CustomTransitionPage(
            key: state.pageKey,
            child: const SettingsScreenView(),
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) {
              const begin = Offset(1.0, 0.0);
              const end = Offset.zero;
              const curve = Curves.easeInOut;
              var tween = Tween<Offset>(begin: begin, end: end)
                  .chain(CurveTween(curve: curve));

              var offsetAnimation = animation.drive(tween);

              return SlideTransition(
                position: offsetAnimation,
                child: child,
              );
            },
          );
        },
      ),
      GoRoute(
        path: mainLayoutScreenPath,
        name: "/mainLayoutScreenPath",
        pageBuilder: (BuildContext context, GoRouterState state) {
          return CustomTransitionPage(
            key: state.pageKey,
            child: MainLayout(),
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) {
              const begin = Offset(1.0, 0.0);
              const end = Offset.zero;
              const curve = Curves.easeInOut;
              var tween = Tween<Offset>(begin: begin, end: end)
                  .chain(CurveTween(curve: curve));

              var offsetAnimation = animation.drive(tween);

              return SlideTransition(
                position: offsetAnimation,
                child: child,
              );
            },
          );
        },
      ),
      GoRoute(
        path: mobileHrMainScreenPath,
        name: "/mobileHrMainScreenPath",
        pageBuilder: (BuildContext context, GoRouterState state) {
          return CustomTransitionPage(
            key: state.pageKey,
            child: const MobileHrMainView(),
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) {
              const begin = Offset(1.0, 0.0);
              const end = Offset.zero;
              const curve = Curves.easeInOut;
              var tween = Tween<Offset>(begin: begin, end: end)
                  .chain(CurveTween(curve: curve));

              var offsetAnimation = animation.drive(tween);

              return SlideTransition(
                position: offsetAnimation,
                child: child,
              );
            },
          );
        },
      ),
      GoRoute(
        path: posScreenPath,
        name: "/posScreenPath",
        pageBuilder: (BuildContext context, GoRouterState state) {
          return CustomTransitionPage(
            key: state.pageKey,
            child: const PointOfSaleView(),
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) {
              const begin = Offset(1.0, 0.0);
              const end = Offset.zero;
              const curve = Curves.easeInOut;
              var tween = Tween<Offset>(begin: begin, end: end)
                  .chain(CurveTween(curve: curve));

              var offsetAnimation = animation.drive(tween);

              return SlideTransition(
                position: offsetAnimation,
                child: child,
              );
            },
          );
        },
      ),
      GoRoute(
        path: mobileCatalogMainScreenPath,
        name: "/mobileCatalogMainScreenPath",
        pageBuilder: (BuildContext context, GoRouterState state) {
          return CustomTransitionPage(
            key: state.pageKey,
            child: const MobileCatalogMainView(),
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) {
              const begin = Offset(1.0, 0.0);
              const end = Offset.zero;
              const curve = Curves.easeInOut;
              var tween = Tween<Offset>(begin: begin, end: end)
                  .chain(CurveTween(curve: curve));

              var offsetAnimation = animation.drive(tween);

              return SlideTransition(
                position: offsetAnimation,
                child: child,
              );
            },
          );
        },
      ),
      GoRoute(
        path: mobileSelectedCatalogDetailsView,
        name: "/mobileSelectedCatalogDetailsView",
        pageBuilder: (BuildContext context, GoRouterState state) {
          return CustomTransitionPage(
            key: state.pageKey,
            child: MobileSelectedCatalogDetailsView(
              selectedCategory: state.extra as CatalogEntity,
            ),
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) {
              const begin = Offset(1.0, 0.0);
              const end = Offset.zero;
              const curve = Curves.easeInOut;
              var tween = Tween<Offset>(begin: begin, end: end)
                  .chain(CurveTween(curve: curve));

              var offsetAnimation = animation.drive(tween);

              return SlideTransition(
                position: offsetAnimation,
                child: child,
              );
            },
          );
        },
      ),
      GoRoute(
        path: mobileCategoryDetailsViewScreenPath,
        name: "/mobileCategoryDetailsViewScreenPath",
        pageBuilder: (BuildContext context, GoRouterState state) {
          return CustomTransitionPage(
            key: state.pageKey,
            child: MobileCategoryDetailsView(
              selectedCategory: state.extra as CategoryEntity,
            ),
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) {
              const begin = Offset(1.0, 0.0);
              const end = Offset.zero;
              const curve = Curves.easeInOut;
              var tween = Tween<Offset>(begin: begin, end: end)
                  .chain(CurveTween(curve: curve));

              var offsetAnimation = animation.drive(tween);

              return SlideTransition(
                position: offsetAnimation,
                child: child,
              );
            },
          );
        },
      ),
      GoRoute(
        path: mobileItemDetailsViewScreenPath,
        name: "/mobileItemDetailsViewScreenPath",
        pageBuilder: (BuildContext context, GoRouterState state) {
          return CustomTransitionPage(
            key: state.pageKey,
            child: const MobileItemDetailsView(),
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) {
              const begin = Offset(1.0, 0.0);
              const end = Offset.zero;
              const curve = Curves.easeInOut;
              var tween = Tween<Offset>(begin: begin, end: end)
                  .chain(CurveTween(curve: curve));

              var offsetAnimation = animation.drive(tween);

              return SlideTransition(
                position: offsetAnimation,
                child: child,
              );
            },
          );
        },
      ),
      GoRoute(
        path: mobileUpdateItemDetailsViewScreenPath,
        name: "/mobileUpdateItemDetailsViewScreenPath",
        pageBuilder: (BuildContext context, GoRouterState state) {
          return CustomTransitionPage(
            key: state.pageKey,
            child: const MobileUpdateItemDetailsView(),
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) {
              const begin = Offset(1.0, 0.0);
              const end = Offset.zero;
              const curve = Curves.easeInOut;
              var tween = Tween<Offset>(begin: begin, end: end)
                  .chain(CurveTween(curve: curve));

              var offsetAnimation = animation.drive(tween);

              return SlideTransition(
                position: offsetAnimation,
                child: child,
              );
            },
          );
        },
      ),
      GoRoute(
        path: mobileCatalogSettingsViewScreenPath,
        name: "/mobileCatalogSettingsViewScreenPath",
        pageBuilder: (BuildContext context, GoRouterState state) {
          return CustomTransitionPage(
            key: state.pageKey,
            child: MobileCatalogSettingsView(
              selectedCatalog: state.extra as CatalogEntity,
            ),
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) {
              const begin = Offset(1.0, 0.0);
              const end = Offset.zero;
              const curve = Curves.easeInOut;
              var tween = Tween<Offset>(begin: begin, end: end)
                  .chain(CurveTween(curve: curve));

              var offsetAnimation = animation.drive(tween);

              return SlideTransition(
                position: offsetAnimation,
                child: child,
              );
            },
          );
        },
      ),
    ],
  );
}
