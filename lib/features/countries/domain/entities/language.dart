class Language {
  final String code;
  final String name;

  const Language({required this.code, required this.name});

  factory Language.fromJson(Map<String, dynamic> json) =>
      Language(code: json['code'] as String, name: json['name'] as String);

  Map<String, dynamic> toJson() => {'code': code, 'name': name};

  Language copyWith({String? code, String? name}) =>
      Language(code: code ?? this.code, name: name ?? this.name);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Language && other.code == code && other.name == name;

  @override
  int get hashCode => Object.hash(code, name);

  @override
  String toString() => 'Language(code: $code, name: $name)';
}
