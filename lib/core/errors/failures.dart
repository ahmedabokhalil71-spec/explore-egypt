import 'package:equatable/equatable.dart';

abstract class Failure extends Equatable {
  const Failure(this.errMessage);

  final String errMessage;

  String get message => errMessage;

  @override
  List<Object?> get props => [errMessage];
}

class ServerFailure extends Failure {
  const ServerFailure(super.errMessage);
}

class CacheFailure extends Failure {
  const CacheFailure(super.errMessage);
}
