import 'package:equatable/equatable.dart';

class FavoriteEvent extends Equatable {
  @override
  List<Object> get props => [];
}

class AddFavorite extends FavoriteEvent {
  final String item;

  AddFavorite(this.item);

  @override
  List<Object> get props => [item];
}

class RemoveFavorite extends FavoriteEvent {
  final String item;

  RemoveFavorite(this.item);

  @override
  List<Object> get props => [item];
}

class ToggleFavorite extends FavoriteEvent{
  final String item;

  ToggleFavorite(this.item);

  @override
  List<Object> get props => [item];
}