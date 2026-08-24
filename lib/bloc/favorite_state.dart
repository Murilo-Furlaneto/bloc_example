import 'package:equatable/equatable.dart';

class FavoriteState extends Equatable {
  const FavoriteState();

  @override
  List<Object> get props => [];
}

class FavoriteInitial extends FavoriteState {
}

class FavoriteloadingState extends FavoriteState {
}

class AddFavoriteEvent extends FavoriteState {
  final List<String> favorites;
  final int favoriteCount;

  const AddFavoriteEvent({
    required this.favorites,
    required this.favoriteCount,
  });

  @override
  List<Object> get props => [favorites, favoriteCount];
}

class FavoriteLoadedState extends FavoriteState {
  final List<String> favorites;
  final int favoriteCount;

  const FavoriteLoadedState({
    required this.favorites,
    required this.favoriteCount,
  });

  @override
  List<Object> get props => [favorites, favoriteCount];
}

class ErrorState extends FavoriteState {
  final String message;

  const ErrorState({required this.message});

  @override
  List<Object> get props => [message];
}

class RemoveFavoriteEvent extends FavoriteState {
  final List<String> favorites;
  final int favoriteCount;

  const RemoveFavoriteEvent({
    required this.favorites,
    required this.favoriteCount,
  });

  @override
  List<Object> get props => [favorites, favoriteCount];
}