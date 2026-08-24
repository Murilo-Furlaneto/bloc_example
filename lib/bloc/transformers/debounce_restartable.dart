import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rxdart/rxdart.dart';

EventTransformer<T> debounceRestartable<T>(
    Duration duration,
    ) {
  return (events, mapper) {
    return restartable<T>()(
      events.debounceTime(duration),
      mapper,
    );
  };
}
