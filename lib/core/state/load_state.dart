import 'package:equatable/equatable.dart';

sealed class LoadState<T> extends Equatable {
  const LoadState();
  @override
  List<Object?> get props => [];
}

final class Initial<T> extends LoadState<T> {
  const Initial();
}

final class Loading<T> extends LoadState<T> {
  const Loading();
}

final class LoadSuccess<T> extends LoadState<T> {
  final T data;
  const LoadSuccess(this.data);
  @override
  List<Object?> get props => [data];
}

final class LoadFailure<T> extends LoadState<T> {
  final String message;
  const LoadFailure(this.message);
  @override
  List<Object?> get props => [message];
}
