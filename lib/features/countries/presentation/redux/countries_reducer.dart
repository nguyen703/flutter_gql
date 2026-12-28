import 'package:flutter_gql/core/state/load_state.dart';
import 'package:flutter_gql/features/countries/presentation/redux/countries_actions.dart';

import 'countries_state.dart';

CountriesState countriesReducer(CountriesState state, dynamic action) {
  if (action is! CountriesAction) return state;

  return switch (action) {
    FetchCountries() => state.copyWith(list: const Loading()),
    FetchCountriesSuccess(:final countries) => state.copyWith(
      list: LoadSuccess(countries),
    ),
    FetchCountriesFailure(:final message) => state.copyWith(
      list: LoadFailure(message),
    ),
    FetchCountry() => state.copyWith(detail: const Loading()),
    FetchCountrySuccess(:final country) => state.copyWith(
      detail: LoadSuccess(country),
    ),
    FetchCountryFailure(:final message) => state.copyWith(
      detail: LoadFailure(message),
    ),
  };
}
