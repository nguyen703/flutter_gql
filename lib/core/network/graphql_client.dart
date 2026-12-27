import 'package:graphql/client.dart';

const _endpoint = 'https://countries.trevorblades.com/';

GraphQLClient createGraphQLClient() {
  final httpLink = HttpLink(_endpoint);

  return GraphQLClient(
    link: httpLink,
    cache: GraphQLCache(),
    defaultPolicies: DefaultPolicies(
      query: Policies(fetch: FetchPolicy.noCache),
    ),
  );
}
