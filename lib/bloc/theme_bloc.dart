import 'package:bloc/bloc.dart';
import 'package:bloc_example/bloc/theme_event.dart';
import 'package:bloc_example/bloc/theme_state.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';

class ThemeBloc extends HydratedBloc<ThemeEvent, ThemeState> {
  ThemeBloc() : super(const ThemeState()) {
    on<ToggleThemeEvent>(_onToggleTheme);
    on<SetLightThemeEvent>(_onSetLightTheme);
    on<SetDarkThemeEvent>(_onSetDarkTheme);
  }

  void _onToggleTheme(
    ToggleThemeEvent event,
    Emitter<ThemeState> emit,
  ) {
    emit(
      ThemeState(
        isDarkMode: !state.isDarkMode,
      ),
    );
  }

  void _onSetLightTheme(
    SetLightThemeEvent event,
    Emitter<ThemeState> emit,
  ) {
    emit(
      const ThemeState(
        isDarkMode: false,
      ),
    );
  }

  void _onSetDarkTheme(
    SetDarkThemeEvent event,
    Emitter<ThemeState> emit,
  ) {
    emit(
      const ThemeState(
        isDarkMode: true,
      ),
    );
  }

  @override
  ThemeState? fromJson(Map<String, dynamic> json) {
   return ThemeState.fromJson(json);
  }

  @override
  Map<String, dynamic>? toJson(ThemeState state) {
   return state.toJson();
  }
}
