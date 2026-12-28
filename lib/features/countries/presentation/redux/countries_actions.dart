import 'package:flutter_gql/features/countries/domain/entities/country.dart';

sealed class CountriesAction {
  const CountriesAction();
}

final class FetchCountries extends CountriesAction {
  const FetchCountries();
}

final class FetchCountriesSuccess extends CountriesAction {
  final List<Country> countries;
  const FetchCountriesSuccess(this.countries);
}

final class FetchCountriesFailure extends CountriesAction {
  final String message;
  const FetchCountriesFailure(this.message);
}

final class FetchCountry extends CountriesAction {
  final String code;
  const FetchCountry(this.code);
}

final class FetchCountrySuccess extends CountriesAction {
  final Country? country;
  const FetchCountrySuccess(this.country);
}

final class FetchCountryFailure extends CountriesAction {
  final String message;
  const FetchCountryFailure(this.message);
}
