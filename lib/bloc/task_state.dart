import '../model/task_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'task_state.freezed.dart';

@freezed
class TaskState with _$TaskState {
  const factory TaskState.loading() = LoadingTaskState;
  const factory TaskState.success(List<TaskModel> tasks) = SuccessTaskState;
  const factory TaskState.error(String errorMessage) = ErrorTaskState;
}
