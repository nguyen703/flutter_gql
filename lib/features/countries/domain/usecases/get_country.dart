import 'package:flutter_gql/features/countries/domain/entities/country.dart';
import 'package:flutter_gql/features/countries/domain/repositories/countries_repository.dart';

class GetCountry {
  final CountriesRepository _repository;

  new(this._repository);

  Future<Country?> call({required String code}) =>
      _repository.getCountry(code: code);
}
