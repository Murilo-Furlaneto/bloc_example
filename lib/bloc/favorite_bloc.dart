
import 'package:bloc/bloc.dart';
import 'package:bloc_example/bloc/favorite_event.dart';
import 'package:bloc_example/bloc/favorite_state.dart';

class FavoriteBloc extends Bloc<FavoriteEvent, FavoriteState> {
  FavoriteBloc() : super(FavoriteInitial()) {
    on<FavoriteEvent>(_onFavoriteEvent);
  }

  String _normalizeFavorite(dynamic value) {
    if (value is List) {
      if (value.isEmpty) return '';
      return value.first.toString();
    }

    return value?.toString() ?? '';
  }

  List<String> _normalizeFavorites(dynamic value) {
    if (value is List) {
      return value.map((item) => item.toString()).toList();
    }

    if (value == null) {
      return <String>[];
    }

    return [value.toString()];
  }

  void _onFavoriteEvent(FavoriteEvent event, Emitter<FavoriteState> emit) {
    emit(FavoriteloadingState());

    if (event is AddFavoriteEvent) {
      final addEvent = event as AddFavoriteEvent;
      final item = _normalizeFavorite(addEvent.favorites);
      final favorites = _normalizeFavorites(addEvent.favorites);

      if (favorites.contains(item)) {
        emit(ErrorState(message: 'Item already in favorites'));
        return;
      }

      favorites.add(item);
      emit(FavoriteLoadedState(
        favorites: favorites,
        favoriteCount: favorites.length,
      ));
      return;
    }

    if (event is RemoveFavoriteEvent) {
      final removeEvent = event as RemoveFavoriteEvent;
      final item = _normalizeFavorite(removeEvent.favorites);
      final favorites = _normalizeFavorites(removeEvent.favorites);

      if (!favorites.contains(item)) {
        emit(ErrorState(message: 'Item not found in favorites'));
        return;
      }

      favorites.remove(item);
      emit(FavoriteLoadedState(
        favorites: favorites,
        favoriteCount: favorites.length,
      ));
    }
  }
}