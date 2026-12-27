const getCountriesQuery = r'''
  query GetCountries {
    countries {
      code
      name
      native
      emoji
      capital
      phone
      currencies
      languages { code name }
    }
  }
''';

const getCountryQuery = r'''
  query GetCountry($code: ID!) {
    country(code: $code) {
      code
      name
      native
      emoji
      capital
      phone
      currencies
      languages { code name }
    }
  }
''';
