import 'package:flutter/material.dart';
import 'package:flutter_gql/app/store/app_state.dart';
import 'package:flutter_gql/core/state/load_state.dart';
import 'package:flutter_redux/flutter_redux.dart';

import 'countries_vm.dart';
import 'country_detail_page.dart';
import 'redux/countries_actions.dart';

class CountriesPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pays')),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: StoreConnector<AppState, CountriesVM>(
          distinct: true,
          converter: CountriesVM.fromStore,
          onInit: (store) => store.dispatch(const FetchCountries()),
          builder: (context, vm) {
            return switch (vm.countries) {
              Initial() ||
              Loading() => const Center(child: CircularProgressIndicator()),
              LoadFailure(:final message) => _ErrorView(
                message: message,
                onRetry: vm.onRefresh,
              ),
              LoadSuccess(:final data) => RefreshIndicator(
                onRefresh: () => vm.onRefresh(),
                child: ListView.separated(
                  separatorBuilder: (_, _) => const Divider(height: 1),
                  itemCount: data.length,
                  itemBuilder: (_, i) {
                    final country = data[i];
                    return ListTile(
                      leading: Text(
                        country.flag,
                        style: const TextStyle(fontSize: 28),
                      ),
                      title: Text(country.name),
                      subtitle: Text(country.capital ?? '—'),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => CountryDetailPage(code: country.code),
                        ),
                      ),
                    );
                  },
                ),
              ),
            };
          },
        ),
      ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;
  const _ErrorView({required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(message, textAlign: TextAlign.center),
          const SizedBox(height: 16),
          FilledButton(onPressed: onRetry, child: const Text('Réessayer')),
        ],
      ),
    ),
  );
}
