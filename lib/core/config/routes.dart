import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:pghive/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:pghive/features/auth/presentation/bloc/auth_event_state.dart';
import 'package:pghive/features/auth/presentation/routes/login_routes.dart';
import 'package:pghive/features/auth/presentation/routes/signup_routes.dart';
import 'package:pghive/features/auth/presentation/routes/forgot_password_routes.dart';
import 'package:pghive/features/home/presentation/routes/home_routes.dart';
import 'package:pghive/features/home/presentation/routes/property_details_routes.dart';
import 'package:pghive/features/splash/presentation/routes/splash_routes.dart';
import 'package:pghive/features/profile/presentation/routes/profile_routes.dart';
import 'package:pghive/features/units/presentation/routes/unit_routes.dart';

// --- Global Registry (Replaces the "part" directive pattern but keeps structure) ---
class AppRoutes {
  static final splash = SplashRoutes.route;
  static final login = LoginRoutes.route;
  static final signup = SignupRoutes.route;
  static final forgotPassword = ForgotPasswordRoutes.route;
  static final home = HomeRoutes.route;
  static final propertyDetails = PropertyDetailsRoutes.route;
}



// --- Main Router Class ---
class AppRouter {
  static final GlobalKey<NavigatorState> rootNavigatorKey =
      GlobalKey<NavigatorState>();

  final AuthBloc authBloc;

  AppRouter(this.authBloc);

  late final GoRouter router = GoRouter(
    navigatorKey: rootNavigatorKey,
    debugLogDiagnostics: kDebugMode,
    initialLocation: AppRoutes.splash.path,

    // Refresh listener for Auth State changes
    refreshListenable: GoRouterRefreshStream(authBloc.stream),

    // Global Redirect Logic
    redirect: (context, state) {
      final authState = authBloc.state;
      final currentPath = state.uri.path;

      final isLogin = currentPath == AppRoutes.login.path;
      final isSignup = currentPath == AppRoutes.signup.path;
      final isForgotPassword = currentPath == AppRoutes.forgotPassword.path;
      final isSplash = currentPath == AppRoutes.splash.path;
      final isPublicRoute = isLogin || isSignup || isSplash || isForgotPassword;



      // --- 1. Initial / Loading States ---
      if (authState is AuthInitial || authState is AuthLoading) {
        return null; // Stay on current path while loading (usually splash)
      }

      final isAuthenticated = authState is AuthAuthenticated;

      // --- 2. Unauthenticated User ---
      if (!isAuthenticated) {
        // If on Splash or trying to access a protected route, go to Login
        if (isSplash || !isPublicRoute) {
          return AppRoutes.login.path;
        }
        return null; // Stay on Login/Signup/ForgotPassword
      }

      // --- 3. Authenticated User ---
      if (isAuthenticated) {
        // Every time we are authenticated and on a public-only page (Splash, Login, etc.),
        // we MUST go to Home. This fixes the issue of redirecting back to Profile 
        // after logging out and logging back in.
        if (isPublicRoute) {
          return AppRoutes.home.path;
        }
        return null; // Allow staying on protected routes (Profile, PropertyDetails, etc.)
      }

      return null;
    },

    // Route Definitions
    routes: [
      SplashRoutes.router(),
      LoginRoutes.router(),
      SignupRoutes.router(),
      ForgotPasswordRoutes.router(),
      HomeRoutes.router(),
      PropertyDetailsRoutes.router(),
      ProfileRoutes.router(),
      ...UnitRoutes.routers(),
    ],
  );
}

// Helper for stream listening
class GoRouterRefreshStream extends ChangeNotifier {
  GoRouterRefreshStream(Stream<dynamic> stream) {
    notifyListeners();
    _subscription = stream.asBroadcastStream().listen(
      (dynamic _) => notifyListeners(),
    );
  }

  late final dynamic _subscription;

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}
