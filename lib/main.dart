import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pghive/core/config/routes.dart';
import 'package:pghive/core/config/theme.dart';
import 'package:pghive/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:pghive/features/auth/presentation/bloc/auth_event_state.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  final authBloc = AuthBloc()..add(AuthCheckRequested());

  runApp(BlocProvider.value(value: authBloc, child: MyApp(authBloc: authBloc)));
}

class MyApp extends StatelessWidget {
  final AuthBloc authBloc;
  const MyApp({super.key, required this.authBloc});

  @override
  Widget build(BuildContext context) {
    final appRouter = AppRouter(authBloc);

    return MaterialApp.router(
      title: 'pghive',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      routerConfig: appRouter.router,
      debugShowCheckedModeBanner: false,
    );
  }
}
