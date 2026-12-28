import 'package:flutter_gql/app/store/app_state.dart';
import 'package:flutter_gql/core/error/exceptions.dart';
import 'package:flutter_gql/features/countries/domain/usecases/get_countries.dart';
import 'package:flutter_gql/features/countries/domain/usecases/get_country.dart';
import 'package:redux/redux.dart';

import 'countries_actions.dart';

class CountriesMiddleware extends MiddlewareClass<AppState> {
  final GetCountries _getCountries;
  final GetCountry _getCountry;

  new(this._getCountries, this._getCountry);

  @override
  call(Store<AppState> store, action, NextDispatcher next) {
    // Send Loading to the reducer
    next(action);

    // Main actions
    switch (action) {
      case FetchCountries():
        _loadCountries(store);
      case FetchCountry(:final code):
        _loadCountry(store, code);
    }
  }

  Future<void> _loadCountries(Store<AppState> store) async {
    try {
      final countries = await _getCountries();
      store.dispatch(FetchCountriesSuccess(countries));
    } on AppNetworkException catch (e) {
      store.dispatch(FetchCountriesFailure(e.message));
    } catch (_) {
      store.dispatch(const FetchCountriesFailure('Erreur inattendue'));
    }
  }

  Future<void> _loadCountry(Store<AppState> store, String code) async {
    try {
      final country = await _getCountry(code: code);
      store.dispatch(FetchCountrySuccess(country));
    } on AppNetworkException catch (e) {
      store.dispatch(FetchCountryFailure(e.message));
    } catch (_) {
      store.dispatch(const FetchCountryFailure('Erreur intattendue'));
    }
  }
}
