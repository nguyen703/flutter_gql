import 'package:equatable/equatable.dart';
import 'package:flutter_gql/features/countries/presentation/redux/countries_state.dart';

class AppState extends Equatable {
  final CountriesState countries;

  const new({required this.countries});

  factory AppState.initial() => AppState(countries: CountriesState.initial());

  AppState copyWith({CountriesState? countries}) =>
      AppState(countries: countries ?? this.countries);

  @override
  List<Object?> get props => [countries];
}
