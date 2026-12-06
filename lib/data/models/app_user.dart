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
    password: map['password'] ?? '',
    birthday: map['birthday'] ?? '',
    address: map['address'] ?? '',
    postalCode: '${map['postalCode'] ?? ''}',
    city: map['city'] ?? '',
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
