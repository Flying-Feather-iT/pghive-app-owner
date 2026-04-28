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

      // ignore: avoid_print
      print('Router Check: path=$currentPath, state=$authState');

      // Determine if the current route is protected or public
      final isLogin = currentPath == AppRoutes.login.path;
      final isSignup = currentPath == AppRoutes.signup.path;
      final isForgotPassword = currentPath == AppRoutes.forgotPassword.path;
      final isSplash = currentPath == AppRoutes.splash.path;

      // Define what routes require authentication
      // In this model, we can check the path against our known protected routes
      // Or use a simpler logic: Any route NOT in (Splash, Login, Signup) is protected.
      final isPublicRoute = isLogin || isSignup || isSplash || isForgotPassword;


      // --- 1. Loading / Initial State ---
      if (authState is AuthInitial) {
        // Only force redirect to splash on app start (AuthInitial)
        if (!isSplash) {
          return AppRoutes.splash.path;
        }
        return null; // Stay on splash
      }

      // If we are currently loading (like after clicking login), do not redirect.
      // Let the UI handle the loading spinner in place.
      if (authState is AuthLoading) {
        return null;
      }

      final isAuthenticated = authState is AuthAuthenticated;

      // --- 2. Unauthenticated User ---
      if (!isAuthenticated) {
        // If on Splash, go to Login
        if (isSplash) {
          return AppRoutes.login.path;
        }

        // If trying to access a protected route (i.e., NOT public), redirect to Login
        if (!isPublicRoute) {
          return AppRoutes.login.path;
          // You could also save the intended location to redirect back after login
          // queryParams: {'next': currentPath}
        }
        return null; // Details: Stay on Login/Signup
      }

      // --- 3. Authenticated User ---
      if (isAuthenticated) {
        // If user is logged in but on a public-only route (Login/Signup/Splash), redirect to Home
        if (isPublicRoute) {
          return AppRoutes.home.path;
        }
        return null; // Allow access to protected routes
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
