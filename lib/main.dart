import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pghive/core/config/routes.dart';
import 'package:pghive/core/config/theme.dart';
import 'package:pghive/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:pghive/features/auth/presentation/bloc/auth_event_state.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Create AuthBloc instance here (could be injected via GetIt)
    final authBloc = AuthBloc()..add(AuthCheckRequested());
    final appRouter = AppRouter(authBloc);

    return BlocProvider(
      create: (context) => authBloc,
      child: MaterialApp.router(
        title: 'pghive',
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.system,
        routerConfig: appRouter.router,
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
