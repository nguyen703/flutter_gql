import 'package:flutter_gql/features/countries/domain/entities/country.dart';
import 'package:flutter_gql/features/countries/domain/repositories/countries_repository.dart';

class GetCountries {
  final CountriesRepository _repository;

  new(this._repository);

  Future<List<Country>> call() => _repository.getCountries();
}
