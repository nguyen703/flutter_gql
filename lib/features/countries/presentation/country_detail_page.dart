import 'package:flutter/material.dart';
import 'package:flutter_gql/app/store/app_state.dart';
import 'package:flutter_gql/core/state/load_state.dart';
import 'package:flutter_gql/features/countries/domain/entities/country.dart';
import 'package:flutter_redux/flutter_redux.dart';

import 'country_detail_vm.dart';
import 'redux/countries_actions.dart';

class CountryDetailPage extends StatelessWidget {
  final String code;
  const CountryDetailPage({super.key, required this.code});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(code)),
    body: StoreConnector<AppState, CountryDetailVM>(
      distinct: true,
      onInit: (store) => store.dispatch(FetchCountry(code)),
      converter: CountryDetailVM.fromStore,
      builder: (context, vm) => switch (vm.country) {
        Initial() ||
        Loading() => const Center(child: CircularProgressIndicator()),
        LoadFailure(:final message) => Center(child: Text(message)),
        LoadSuccess(data: null) => const Center(
          child: Text('Pays introuvable'),
        ),
        LoadSuccess(data: final Country country) => _Details(country: country),
      },
    ),
  );
}

class _Details extends StatelessWidget {
  final Country country;
  const _Details({required this.country});

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(16),
    children: [
      Center(child: Text(country.flag, style: const TextStyle(fontSize: 72))),
      const SizedBox(height: 8),
      Center(
        child: Text(
          country.name,
          style: Theme.of(context).textTheme.headlineSmall,
        ),
      ),
      Center(child: Text(country.nativeName)),
      const SizedBox(height: 24),
      _Row(label: 'Capitale', value: country.capital ?? '—'),
      _Row(label: 'Indicatif', value: '+${country.phoneCode}'),
      _Row(label: 'Monnaies', value: country.currencies.join(', ')),
      _Row(
        label: 'Langues',
        value: country.languages.map((l) => l.name).join(', '),
      ),
    ],
  );
}

class _Row extends StatelessWidget {
  final String label;
  final String value;
  const _Row({required this.label, required this.value});

  @override
  Widget build(BuildContext context) =>
      ListTile(title: Text(label), trailing: Text(value));
}
