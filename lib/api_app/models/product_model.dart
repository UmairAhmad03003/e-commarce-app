import 'dart:convert';

Welcome welcomeFromJson(String str) {
  return Welcome.fromJson(json.decode(str));
}

String welcomeToJson(Welcome data) {
  return json.encode(data.toJson());
}

class Welcome {
  final int? id;
  final String? email;
  final String? password;
  final String? name;
  final String? role;
  final String? avatar;
  final DateTime? creationAt;
  final DateTime? updatedAt;

  Welcome({
    this.id,
    this.email,
    this.password,
    this.name,
    this.role,
    this.avatar,
    this.creationAt,
    this.updatedAt,
  });

  factory Welcome.fromJson(Map<String, dynamic> json) {
    return Welcome(
      id: json["id"],
      email: json["email"],
      password: json["password"],
      name: json["name"],
      role: json["role"],
      avatar: json["avatar"],
      creationAt:
          json["creationAt"] == null
              ? null
              : DateTime.parse(json["creationAt"]),
      updatedAt:
          json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "email": email,
      "password": password,
      "name": name,
      "role": role,
      "avatar": avatar,
      "creationAt": creationAt?.toIso8601String(),
      "updatedAt": updatedAt?.toIso8601String(),
    };
  }
}
