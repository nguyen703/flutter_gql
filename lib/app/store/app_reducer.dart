import 'package:flutter_gql/features/countries/presentation/redux/countries_reducer.dart';

import 'app_state.dart';

AppState appReducer(AppState state, dynamic action) =>
    AppState(countries: countriesReducer(state.countries, action));
