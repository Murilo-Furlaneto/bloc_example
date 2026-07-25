import 'package:bloc/bloc.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:bloc_example/bloc/form_event.dart';
import 'package:bloc_example/bloc/form_state.dart';

class FormBloc extends Bloc<FormEvent, FormBlocState> {
  FormBloc() : super(const FormBlocState.initial()) {
    on<FormEventSendForm>(_onSendForm, transformer: droppable());
  }

  Future<void> _onSendForm(
      FormEventSendForm event, Emitter<FormBlocState> emit) async {
    emit(const FormBlocState.loading());
    try {
      await Future.delayed(const Duration(seconds: 2));
      emit(const FormBlocState.success());
    } catch (e) {
      emit(FormBlocState.error(e.toString()));
    }
  }
}
