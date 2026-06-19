import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_app/core/routes/app_router.dart';
import 'package:my_app/core/theme/cubit/theme_cubit.dart';
import 'package:my_app/main.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notificationsEnabled = true;
  bool _darkThemeEnabled = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        children: [
          SwitchListTile(
            title: const Text('Enable Notifications'),
            value: _notificationsEnabled,
            onChanged: (val) {
              setState(() {
                _notificationsEnabled = val;
              });
            },
          ),
          BlocBuilder<ThemeCubit, ThemeMode>(
            builder: (context, themeState) {
              return SwitchListTile(
                title: const Text('Dark Theme'),
                value: themeState == ThemeMode.dark,
                onChanged: (val) {
                  context.read<ThemeCubit>().toggleTheme(val);
                },
              );
            },
          ),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                minimumSize: const Size.fromHeight(50),
              ),
              onPressed: () {
                Navigator.pushReplacementNamed(context, AppRouter.login);
              },
              child: const Text('Sign Out'),
            ),
          ),
        ],
      ),
    );
  }
}
