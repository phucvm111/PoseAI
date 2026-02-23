class UserProfile {
  final String uid;
  final String? email;
  final String fullName;
  final int age;
  final String phone;
  final DateTime createdAt;
  final DateTime updatedAt;

  UserProfile({
    required this.uid,
    required this.fullName,
    required this.age,
    required this.phone,
    required this.createdAt,
    required this.updatedAt,
    this.email,
  });

  Map<String, dynamic> toMap() => {
    'uid': uid,
    'email': email,
    'fullName': fullName,
    'age': age,
    'phone': phone,
    'createdAt': createdAt.toIso8601String(),
    'updatedAt': updatedAt.toIso8601String(),
  };

  static UserProfile fromMap(Map<String, dynamic> map) => UserProfile(
    uid: map['uid'] as String,
    email: map['email'] as String?,
    fullName: map['fullName'] as String? ?? '',
    age: (map['age'] as num?)?.toInt() ?? 0,
    phone: map['phone'] as String? ?? '',
    createdAt: DateTime.tryParse(map['createdAt'] ?? '') ?? DateTime.now(),
    updatedAt: DateTime.tryParse(map['updatedAt'] ?? '') ?? DateTime.now(),
  );
}
