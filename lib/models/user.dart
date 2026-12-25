class User {
  final int id;
  final String name;
  final String username;
  final String email;
  final String phone;
  final String website;
  final String companyName;
  final bool isLoggedIn;

  User({
    this.id = 0,
    required this.name,
    this.username = '',
    required this.email,
    this.phone = '',
    this.website = '',
    this.companyName = '',
    this.isLoggedIn = false,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      username: json['username'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      website: json['website'] ?? '',
      companyName: json['company']?['name'] ?? '',
    );
  }

  // Buat User dari Map (untuk data lokal)
  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      id: map['id'] ?? 0,
      name: map['name'] ?? '',
      username: map['username'] ?? '',
      email: map['email'] ?? '',
      phone: map['phone'] ?? '',
      website: map['website'] ?? '',
      companyName: map['companyName'] ?? '',
      isLoggedIn: map['isLoggedIn'] ?? false,
    );
  }

  // Konversi ke Map (untuk data lokal)
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'username': username,
      'email': email,
      'phone': phone,
      'website': website,
      'companyName': companyName,
      'isLoggedIn': isLoggedIn,
    };
  }

  // Copy with untuk update sebagian
  User copyWith({
    int? id,
    String? name,
    String? username,
    String? email,
    String? phone,
    String? website,
    String? companyName,
    bool? isLoggedIn,
  }) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      username: username ?? this.username,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      website: website ?? this.website,
      companyName: companyName ?? this.companyName,
      isLoggedIn: isLoggedIn ?? this.isLoggedIn,
    );
  }

  // Inisial untuk avatar
  String get initial {
    if (name.isEmpty) return '?';
    return name[0].toUpperCase();
  }
}
