import 'package:equatable/equatable.dart';
import 'package:flutter_gql/app/store/app_state.dart';
import 'package:flutter_gql/core/state/load_state.dart';
import 'package:flutter_gql/features/countries/domain/entities/country.dart';
import 'package:flutter_gql/features/countries/presentation/redux/countries_actions.dart';
import 'package:redux/redux.dart';

class CountriesVM extends Equatable {
  final LoadState<List<Country>> countries;
  final Future<void> Function() onRefresh;

  const new({required this.countries, required this.onRefresh});

  factory fromStore(Store<AppState> store) {
    return CountriesVM(
      countries: store.state.countries.list,
      onRefresh: () => store.dispatch(const FetchCountries()),
    );
  }

  @override
  List<Object?> get props => [countries];
}
