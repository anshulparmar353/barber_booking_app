import 'package:barber_booking_app/features/auth/presentation/view/forgot_password_page.dart';
import 'package:barber_booking_app/features/auth/presentation/view/login_page.dart';
import 'package:barber_booking_app/features/auth/presentation/view/onBoarding_page.dart';
import 'package:barber_booking_app/features/auth/presentation/view/sign_up_page.dart';
import 'package:barber_booking_app/features/auth/presentation/view/splash_page.dart';
import 'package:barber_booking_app/features/barber/barber_dashboard_page.dart';
import 'package:barber_booking_app/features/customer/customeer_dashboard_page.dart';
import 'package:go_router/go_router.dart';

part 'app_routes.dart';

class AppRouter {
  AppRouter._();

  static GoRouter createRouter() {
    return GoRouter(
      initialLocation: AppRoutes.splashScreen,

      routes: [
        GoRoute(
          path: AppRoutes.splashScreen,
          builder: (context, state) => const SplashPage(),
        ),

        GoRoute(
          path: AppRoutes.onboardingScreen,
          builder: (context, state) => const OnboardingPage(),
        ),

        GoRoute(
          path: AppRoutes.loginScreen,
          builder: (context, state) {
            return LoginScreen();
          },
        ),

        GoRoute(
          path: AppRoutes.signupScreen,
          builder: (context, state) {
            return SignupScreen();
          },
        ),

        GoRoute(
          path: AppRoutes.forgotPasswordScreen,
          builder: (context, state) => const ForgotPasswordScreen(),
        ),

        GoRoute(
          path: AppRoutes.barberDashboard,
          builder: (context, state) => const BarberDashboardPage(),
        ),

        GoRoute(
          path: AppRoutes.customerDashboard,
          builder: (context, state) => const CustomerDashboardPage(),
        ),
      ],
    );
  }
}
