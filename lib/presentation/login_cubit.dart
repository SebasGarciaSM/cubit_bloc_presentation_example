import 'package:bloc_presentation/bloc_presentation.dart';
import 'package:cubit_bloc_presentation_example/data/auth_repository.dart';
import 'package:cubit_bloc_presentation_example/presentation/login_presentation_event.dart';
import 'package:cubit_bloc_presentation_example/presentation/login_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginCubit extends Cubit<LoginState>
    with BlocPresentationMixin<LoginState, LoginPresentationEvent> {
  final AuthRepository repository;

  LoginCubit(this.repository) : super(const LoginState());

  void emailChanged(String value) {
    emit(state.copyWith(email: value));
  }

  void passwordChanged(String value) {
    emit(state.copyWith(password: value));
  }

  Future<void> login() async {
    emit(state.copyWith(status: LoginStatus.loading));

    try {
      await repository.login(email: state.email, password: state.password);

      emit(state.copyWith(status: LoginStatus.success));

      //One Time Event
      emitPresentation(NavigateToHome());
    } catch (e) {
      emit(state.copyWith(status: LoginStatus.error));

      //One Time Event
      emitPresentation(ShowErrorMessage('Wrong email or password'));
    }
  }
}
