import 'package:equatable/equatable.dart';
import 'package:flutter_gql/core/state/load_state.dart';
import 'package:flutter_gql/features/countries/domain/entities/country.dart';

class CountriesState extends Equatable {
  final LoadState<List<Country>> list;
  final LoadState<Country?> detail;

  const new({required this.list, required this.detail});

  factory CountriesState.initial() =>
      const CountriesState(list: Initial(), detail: Initial());

  CountriesState copyWith({
    LoadState<List<Country>>? list,
    LoadState<Country?>? detail,
  }) => CountriesState(list: list ?? this.list, detail: detail ?? this.detail);

  @override
  List<Object?> get props => [list, detail];
}
