class User {
  final int userId;
  final String name;
  final String Phone;

  const User({
    required this.userId,
    required this.name,
    required this.Phone,
  });

  const User.empty({
    this.userId = 0,
    this.name = '',
    this.Phone = '',
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
        userId: json['userId'],
        name: json['name'],
        Phone: json['Phone'],
      );

  Map<String, dynamic> toJson() => {
        "userId": userId,
        "name": name,
        "Phone": Phone,
      };
}
