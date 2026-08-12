import 'package:flutter_bloc/flutter_bloc.dart';
import 'login_event.dart';
import 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  LoginBloc() : super(LoginInitial()) {
    on<LoginButtonPressed>((event, emit) async {
      // Loading state
      emit(LoginLoading());

      // थोडा processing time
      await Future.delayed(const Duration(seconds: 2));

      // Empty validation
      if (event.email.isEmpty || event.password.isEmpty) {
        emit(LoginError('Email and Password cannot be empty'));
        return;
      }

      // Email validation
      if (!event.email.contains('@')) {
        emit(LoginError('Please enter a valid email'));
        return;
      }

      // Password validation
      if (event.password.length < 6) {
        emit(LoginError('Password must be at least 6 characters'));
        return;
      }

      // Success
      emit(LoginSuccess());
    });
  }
}