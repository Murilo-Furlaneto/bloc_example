import 'package:bloc_example/bloc/theme_bloc.dart';
import 'package:bloc_example/bloc/theme_event.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ThemePage extends StatelessWidget {

  const ThemePage({ super.key });

   @override
   Widget build(BuildContext context) {
       return Scaffold(
           appBar: AppBar(title: const Text(''),),
           body: Container(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      context.read<ThemeBloc>().add(const ThemeEvent.setLightTheme(ThemeMode.light));
                    },
                    child: const Text('Light Theme'),
                  ),
                  const SizedBox(height: 16.0),
                  ElevatedButton(
                    onPressed: () {
                      context.read<ThemeBloc>().add(const ThemeEvent.setDarkTheme(ThemeMode.dark));
                    },
                    child: const Text('Dark Theme'),
                  ),
                ],
              ),
           ),
       );
  }
}