import 'package:freezed_annotation/freezed_annotation.dart';

part 'form_event.freezed.dart';

@freezed
abstract class FormEvent with _$FormEvent {
  const factory FormEvent.sendForm() = FormEventSendForm;
}