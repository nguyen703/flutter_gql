import 'language.dart';

class Country {
  final String code;
  final String name;
  final String nativeName;
  final String flag;
  final String? capital;
  final String phoneCode;
  final List<String> currencies;
  final List<Language> languages;

  const Country({
    required this.code,
    required this.name,
    required this.nativeName,
    required this.flag,
    this.capital,
    required this.phoneCode,
    this.currencies = const [],
    this.languages = const [],
  });

  factory Country.fromJson(Map<String, dynamic> json) => Country(
    code: json['code'] as String,
    name: json['name'] as String,
    nativeName: json['native'] as String,
    flag: json['emoji'] as String,
    capital: json['capital'] as String?,
    phoneCode: json['phone'] as String,
    currencies: (json['currencies'] as List<dynamic>? ?? [])
        .map((e) => e as String)
        .toList(),
    languages: (json['languages'] as List<dynamic>? ?? [])
        .map((e) => Language.fromJson(e as Map<String, dynamic>))
        .toList(),
  );

  Map<String, dynamic> toJson() => {
    'code': code,
    'name': name,
    'native': nativeName,
    'emoji': flag,
    'capital': capital,
    'phone': phoneCode,
    'currencies': currencies,
    'languages': languages.map((l) => l.toJson()).toList(),
  };

  Country copyWith({
    String? code,
    String? name,
    String? nativeName,
    String? flag,
    String? capital,
    String? phoneCode,
    List<String>? currencies,
    List<Language>? languages,
  }) => Country(
    code: code ?? this.code,
    name: name ?? this.name,
    nativeName: nativeName ?? this.nativeName,
    flag: flag ?? this.flag,
    capital: capital ?? this.capital,
    phoneCode: phoneCode ?? this.phoneCode,
    currencies: currencies ?? this.currencies,
    languages: languages ?? this.languages,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Country &&
          other.code == code &&
          other.name == name &&
          other.nativeName == nativeName &&
          other.flag == flag &&
          other.capital == capital &&
          other.phoneCode == phoneCode &&
          _listEquals(other.currencies, currencies) &&
          _listEquals(other.languages, languages);

  @override
  int get hashCode => Object.hash(
    code,
    name,
    nativeName,
    flag,
    capital,
    phoneCode,
    Object.hashAll(currencies),
    Object.hashAll(languages),
  );

  @override
  String toString() => 'Country(code: $code, name: $name)';
}

bool _listEquals<T>(List<T> a, List<T> b) {
  if (identical(a, b)) return true;
  if (a.length != b.length) return false;
  for (var i = 0; i < a.length; i++) {
    if (a[i] != b[i]) return false;
  }
  return true;
}
