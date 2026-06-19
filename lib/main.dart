import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_app/core/routes/app_router.dart';
import 'package:my_app/core/theme/cubit/theme_cubit.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ThemeCubit>(
      create: (_) => ThemeCubit(),
      child: BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (context, themeState) {
          return MaterialApp(
            title: 'Faculty Management System',
            debugShowCheckedModeBanner: false,
            
            // Clean Light Theme Configuration
            theme: ThemeData(
              useMaterial3: true,
              brightness: Brightness.light,
              scaffoldBackgroundColor: const Color(0xFFF8FAFC),
              colorScheme: ColorScheme.fromSeed(
                seedColor: const Color(0xFF0284C7),
                brightness: Brightness.light,
                background: const Color(0xFFF8FAFC),
              ),
              appBarTheme: const AppBarTheme(
                backgroundColor: Colors.white,
                elevation: 0,
                iconTheme: IconThemeData(color: Color(0xFF64748B)),
              ),
              bottomNavigationBarTheme: const BottomNavigationBarThemeData(
                backgroundColor: Colors.white,
                selectedItemColor: Color(0xFF0284C7),
                unselectedItemColor: Color(0xFF64748B),
              ),
            ),

            // Premium Luxury Dark Theme Configuration
            darkTheme: ThemeData(
              useMaterial3: true,
              brightness: Brightness.dark,
              scaffoldBackgroundColor: const Color(0xFF0F172A),
              colorScheme: ColorScheme.fromSeed(
                seedColor: const Color(0xFF0284C7),
                brightness: Brightness.dark,
                background: const Color(0xFF0F172A),
              ),
              appBarTheme: const AppBarTheme(
                backgroundColor: Color(0xFF1E293B),
                elevation: 0,
                iconTheme: IconThemeData(color: Colors.white70),
              ),
              bottomNavigationBarTheme: const BottomNavigationBarThemeData(
                backgroundColor: Color(0xFF1E293B),
                selectedItemColor: Colors.cyanAccent,
                unselectedItemColor: Colors.white38,
              ),
            ),

            // Dynamically controlled by ThemeCubit state emitter
            themeMode: themeState,
            
            // Core Routing layer management matching your modular structure
            initialRoute: AppRouter.login,
            onGenerateRoute: AppRouter.generateRoute,
          );
        },
      ),
    );
  }
}