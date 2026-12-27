import 'package:flutter_gql/features/countries/domain/entities/country.dart';

abstract class CountriesRepository {
  Future<List<Country>> getCountries();

  Future<Country?> getCountry({required String code});
}
