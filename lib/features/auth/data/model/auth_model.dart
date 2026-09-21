class UserModel {
  int? id;
  String? username;
  String? email;
  String? password;
  String? accessToken;
  String? refreshToken;

  UserModel({
    this.id,
    this.username,
    this.email,
    this.password,
    this.accessToken,
    this.refreshToken,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      username: json['username'],
      email: json['email'],
      accessToken: json['accessToken'],
      refreshToken: json['refreshToken'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'username': username, 'password': password};
  }
}
