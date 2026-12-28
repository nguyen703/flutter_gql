import 'package:flutter_gql/features/countries/domain/usecases/get_countries.dart';
import 'package:flutter_gql/features/countries/domain/usecases/get_country.dart';
import 'package:flutter_gql/features/countries/presentation/redux/countries_middleware.dart';
import 'package:redux/redux.dart';

import 'app_reducer.dart';
import 'app_state.dart';

Store<AppState> createStore({
  required GetCountries getCountries,
  required GetCountry getCountry,
}) => Store<AppState>(
  appReducer,
  initialState: AppState.initial(),
  middleware: [CountriesMiddleware(getCountries, getCountry).call],
);
