import 'package:equatable/equatable.dart';
import 'package:explore_egypt/features/auth/register/domain/register/entities/register_entity.dart';

sealed class RegisterState extends Equatable {
  const RegisterState();

  @override
  List<Object?> get props => [];
}

class RegisterInitial extends RegisterState {
  const RegisterInitial();
}

class RegisterLoading extends RegisterState {
  const RegisterLoading();
}

class RegisterSuccess extends RegisterState {
  final RegisterEntity entity;

  const RegisterSuccess(this.entity);

  @override
  List<Object?> get props => [entity];
}

class RegisterFailure extends RegisterState {
  final String message;

  const RegisterFailure(this.message);

  @override
  List<Object?> get props => [message];
}
