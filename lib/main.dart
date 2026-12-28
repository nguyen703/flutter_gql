import 'package:flutter/material.dart';
import 'package:flutter_gql/app/di.dart';
import 'package:flutter_gql/app/store/app_state.dart';
import 'package:flutter_gql/app/store/store.dart';
import 'package:flutter_gql/features/countries/domain/usecases/get_countries.dart';
import 'package:flutter_gql/features/countries/domain/usecases/get_country.dart';
import 'package:flutter_gql/features/countries/presentation/countries_page.dart';
import 'package:flutter_redux/flutter_redux.dart';
import 'package:redux/redux.dart';

void main() async {
  setupDependencies();
  final store = createStore(
    getCountries: sl.get<GetCountries>(),
    getCountry: sl.get<GetCountry>(),
  );
  runApp(MainApp(store: store));
}

class MainApp extends StatelessWidget {
  const MainApp({super.key, required this.store});

  final Store<AppState> store;

  @override
  Widget build(BuildContext context) {
    return StoreProvider(
      store: store,
      child: const MaterialApp(home: CountriesPage()),
    );
  }
}
