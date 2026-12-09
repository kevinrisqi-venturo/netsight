class NetSightCookie {
  final String name;
  final String value;

  NetSightCookie(this.name, this.value);

  Map<String, dynamic> toJson() => {'name': name, 'value': value};

  @override
  String toString() => '$name=$value';
}
