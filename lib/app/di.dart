import 'package:flutter_gql/core/network/graphql_client.dart';
import 'package:flutter_gql/features/countries/data/repositories/countries_repository_impl.dart';
import 'package:flutter_gql/features/countries/domain/repositories/countries_repository.dart';
import 'package:flutter_gql/features/countries/domain/usecases/get_countries.dart';
import 'package:flutter_gql/features/countries/domain/usecases/get_country.dart';
import 'package:get_it/get_it.dart';
import 'package:graphql/client.dart';

final sl = GetIt.instance;

void setupDependencies() {
  // Core
  sl.registerLazySingleton<GraphQLClient>(createGraphQLClient);

  // Data
  sl.registerLazySingleton<CountriesRepository>(
    () => CountriesRepositoryImpl(sl<GraphQLClient>()),
  );

  // Domain
  sl.registerLazySingleton(() => GetCountries(sl<CountriesRepository>()));
  sl.registerLazySingleton(() => GetCountry(sl<CountriesRepository>()));
}
