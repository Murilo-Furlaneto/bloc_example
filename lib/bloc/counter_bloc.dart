import 'package:bloc/bloc.dart';
import 'package:logger/logger.dart';

part 'counter_event.dart';
part 'counter_state.dart';

class CounterBloc extends Bloc<CounterEvent, CounterState> {
  final Logger _logger = Logger();

  CounterBloc(super.initialState) {
    on<CounterIncrementEvent>(_onIncrement);
    on<CounterDecrementEvent>(_onDecrement);
  }

  void _onIncrement(CounterIncrementEvent event, Emitter<CounterState> emit) {
    final newValue = state.counter + 1;
    _logger.i('Counter incremented to: $newValue');
    emit(CounterStateData(newValue));
  }

  void _onDecrement(CounterDecrementEvent event, Emitter<CounterState> emit) {
    final newValue = state.counter - 1;
    _logger.i('Counter decremented to: $newValue');
    emit(CounterStateData(newValue));
  }
}
