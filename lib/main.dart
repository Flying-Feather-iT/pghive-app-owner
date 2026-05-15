import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pghive/core/config/routes.dart';
import 'package:pghive/core/config/theme.dart';
import 'package:pghive/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:pghive/features/auth/presentation/bloc/auth_event_state.dart';
import 'package:pghive/features/home/presentation/cubit/home_cubit.dart';
import 'package:pghive/features/home/presentation/bloc/bottom_nav/bottom_nav_bloc.dart';
import 'package:pghive/core/bloc/theme_cubit.dart';
import 'package:pghive/features/profile/presentation/cubit/profile_cubit.dart';
import 'package:pghive/features/auth/domain/repositories/auth_repository.dart';
import 'package:pghive/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:pghive/features/home/domain/repositories/property_repository.dart';
import 'package:pghive/features/home/data/repositories/property_repository_impl.dart';

import 'package:pghive/features/units/domain/repositories/unit_repository.dart';
import 'package:pghive/features/units/data/repositories/unit_repository_impl.dart';
import 'package:pghive/features/units/presentation/cubit/unit_cubit.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  final AuthRepository authRepository = AuthRepositoryImpl();
  final PropertyRepository propertyRepository = PropertyRepositoryImpl();
  final UnitRepository unitRepository = UnitRepositoryImpl();
  final authBloc = AuthBloc(authRepository: authRepository)..add(AuthCheckRequested());

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider.value(value: authBloc),
        BlocProvider<HomeCubit>(
          create: (context) => HomeCubit(
            propertyRepository: propertyRepository,
          )..loadProperties(),
        ),
        BlocProvider<UnitCubit>(
          create: (context) => UnitCubit(
            unitRepository: unitRepository,
          ),
        ),
        BlocProvider<BottomNavBloc>(
          create: (context) => BottomNavBloc(),
        ),
        BlocProvider<ThemeCubit>(
          create: (context) => ThemeCubit(),
        ),
        BlocProvider<ProfileCubit>(
          create: (context) => ProfileCubit(),
        ),
      ],
      child: MyApp(authBloc: authBloc),
    ),
  );
}

class MyApp extends StatelessWidget {
  final AuthBloc authBloc;
  const MyApp({super.key, required this.authBloc});

  @override
  Widget build(BuildContext context) {
    final appRouter = AppRouter(authBloc);

    return BlocBuilder<ThemeCubit, ThemeMode>(
      builder: (context, mode) {
        return MaterialApp.router(
          title: 'pghive',
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: mode,
          routerConfig: appRouter.router,
          debugShowCheckedModeBanner: false,
        );
      },
    );
  }
}
