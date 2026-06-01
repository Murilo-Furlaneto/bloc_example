
import 'package:bloc/bloc.dart';
import 'package:bloc_example/bloc/user_event.dart';
import 'package:bloc_example/bloc/user_state.dart';
import 'package:bloc_example/model/user_model.dart';
import 'package:bloc_example/repository/auth_repository.dart';

class UserBloc extends Bloc<UserEvent, UserState>{
  final AuthRepository authRepository;
  UserModel? _currentUser;

  UserBloc({required this.authRepository}) : super(const UserState.initial()){
    on<UserEventLogin>(_onLogin);
    on<UserEventLogout>(_onLogout);
    on<UserEventRefreshToken>(_onRefreshToken);
    on<UserEventFetchCurrentUser>(_onFetchCurrentUser);
  }

  Future<void> _onLogin(UserEventLogin event, Emitter<UserState> emit) async {
    emit(const UserState.loading());
    try {
      final user = await authRepository.login(event.username, event.password);
      _currentUser = user;
      emit(UserState.authenticated(user));
    } catch (e) {
      emit(UserState.error(e.toString()));
    }
  }

  Future<void> _onLogout(UserEventLogout event, Emitter<UserState> emit) async {
    _currentUser = null;
    emit(const UserState.unauthenticated());
  }

  Future<void> _onRefreshToken(UserEventRefreshToken event, Emitter<UserState> emit) async {
    if (_currentUser == null) {
      emit(const UserState.error('No user logged in'));
      return;
    }

    emit(const UserState.loading());
    try {
      final refreshedTokens = await authRepository.refreshToken(_currentUser!.refreshToken);
      
      final updatedUser = _currentUser!.copyWith(
        acessToken: refreshedTokens['accessToken'] as String,
        refreshToken: refreshedTokens['refreshToken'] as String? ?? _currentUser!.refreshToken,
      );
      
      _currentUser = updatedUser;
      emit(UserState.authenticated(updatedUser));
    } catch (e) {
      emit(UserState.error(e.toString()));
    }
  }

  Future<void> _onFetchCurrentUser(UserEventFetchCurrentUser event, Emitter<UserState> emit) async {
    if (_currentUser == null) {
      emit(const UserState.error('No user logged in'));
      return;
    }

    emit(const UserState.loading());
    try {
      final user = await authRepository.getCurrentUser(_currentUser!.acessToken);
      _currentUser = user;
      emit(UserState.authenticated(user));
    } catch (e) {
      emit(UserState.error(e.toString()));
    }
  }
}