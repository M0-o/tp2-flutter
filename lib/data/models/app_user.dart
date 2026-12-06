class AppUser {
  final String login; // the Firestore document id
  final String password, birthday, address, postalCode, city;

  const AppUser({
    required this.login,
    required this.password,
    required this.birthday,
    required this.address,
    required this.postalCode,
    required this.city,
  });

  factory AppUser.fromMap(String login, Map<String, dynamic> map) => AppUser(
    login: login,
    password: _asString(map['password']),
    birthday: _asString(map['birthday'], dateOnly: true),
    address: _asString(map['address']),
    postalCode: _asString(map['postalCode']),
    city: _asString(map['city']),
  );

  // No login here: it's the document id, not a field
  Map<String, dynamic> toMap() => {
    'password': password,
    'birthday': birthday,
    'address': address,
    'postalCode': postalCode,
    'city': city,
  };
}

/// Coerces a Firestore value into a string.
///
/// Firestore may store fields such as [birthday] as a [Timestamp] instead of a
/// string, so a plain assignment would throw a type error. Timestamps and
/// [DateTime] values are formatted instead of being cast directly.
String _asString(Object? value, {bool dateOnly = false}) {
  if (value == null) return '';
  if (value is String) return value;
  if (value is DateTime) {
    return dateOnly ? _formatDate(value) : value.toIso8601String();
  }

  try {
    final dynamic date = (value as dynamic).toDate();
    if (date is DateTime) {
      return dateOnly ? _formatDate(date) : date.toIso8601String();
    }
  } catch (_) {
    // Not a Firestore Timestamp, fall through to toString().
  }

  return value.toString();
}

String _formatDate(DateTime date) =>
    '${date.year.toString().padLeft(4, '0')}-'
    '${date.month.toString().padLeft(2, '0')}-'
    '${date.day.toString().padLeft(2, '0')}';
