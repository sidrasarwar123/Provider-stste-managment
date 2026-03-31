import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_state_managment/provider/theme_changer.dart';

class DarkTheme extends StatefulWidget {
  const DarkTheme({super.key});

  @override
  State<DarkTheme> createState() => _DarkThemeState();
}

class _DarkThemeState extends State<DarkTheme> {
  @override
  Widget build(BuildContext context) {
      final themeChanger = Provider.of<ThemeChanger>(context);
    return Scaffold(
      appBar: AppBar(

        title: Center(child: Text("Subscribe")),
      ),
      body: Column(
        children: [
          RadioListTile<ThemeMode>(
            title: Text("Light Mood",),
            value: ThemeMode.light,
            groupValue: themeChanger.themeMode,
            onChanged: themeChanger.setTheme,
             
            ),
             RadioListTile<ThemeMode>(
            title: Text("Dark Mood"),
            value: ThemeMode.dark,
            groupValue: themeChanger.themeMode,
            onChanged: themeChanger.setTheme,
             
            ),
             RadioListTile<ThemeMode>(
            title: Text("system Mood"),
            value: ThemeMode.system,
            groupValue: themeChanger.themeMode,
            onChanged: themeChanger.setTheme,
             
            ),
            Icon(Icons.favorite),
        ],
      ),
    );
  }
}