import 'package:flutter_gql/core/error/exceptions.dart';
import 'package:flutter_gql/features/countries/data/graphql/countries_queries.dart';
import 'package:flutter_gql/features/countries/domain/entities/country.dart';
import 'package:flutter_gql/features/countries/domain/repositories/countries_repository.dart';
import 'package:graphql/client.dart';

class CountriesRepositoryImpl implements CountriesRepository {
  final GraphQLClient _client;

  new(this._client);

  @override
  Future<List<Country>> getCountries() async {
    final result = await _client.query(
      QueryOptions(document: gql(getCountriesQuery)),
    );

    if (result.hasException) {
      throw AppNetworkException(result.exception.toString());
    }

    final data = result.data?['countries'] as List<dynamic>? ?? [];
    return data
        .map((json) => Country.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<Country?> getCountry({required String code}) async {
    final result = await _client.query(
      QueryOptions(document: gql(getCountryQuery), variables: {'code': code}),
    );

    if (result.hasException) {
      throw AppNetworkException(result.exception.toString());
    }

    final json = result.data?['country'];
    if (json == null) return null;

    return Country.fromJson(json as Map<String, dynamic>);
  }
}
