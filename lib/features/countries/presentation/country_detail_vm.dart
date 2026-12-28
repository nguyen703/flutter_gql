import 'package:equatable/equatable.dart';
import 'package:flutter_gql/app/store/app_state.dart';
import 'package:flutter_gql/core/state/load_state.dart';
import 'package:flutter_gql/features/countries/domain/entities/country.dart';
import 'package:flutter_gql/features/countries/presentation/redux/countries_actions.dart';
import 'package:redux/redux.dart';

class CountryDetailVM extends Equatable {
  final LoadState<Country?> country;
  final void Function(String) onLoad;

  const new({required this.country, required this.onLoad});

  factory fromStore(Store<AppState> store) {
    return CountryDetailVM(
      country: store.state.countries.detail,
      onLoad: (code) {
        store.dispatch(FetchCountry(code));
      },
    );
  }

  @override
  List<Object?> get props => [country];
}
