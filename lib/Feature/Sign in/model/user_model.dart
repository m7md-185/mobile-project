class UserModel {
  final int? id;
  final String firstName;
  final String lastName;
  final int age;
  final String gender;
  final String email;
  final String username;
  final String password;
  final String? image;

  UserModel({
    this.id,
    required this.firstName,
    required this.lastName,
    required this.age,
    required this.gender,
    required this.email,
    required this.username,
    required this.password,
    this.image,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      firstName: json['firstName'],
      lastName: json['lastName'],
      age: json['age'],
      gender: json['gender'],
      email: json['email'],
      username: json['username'],
      password: json['password'],
      image: json['image'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'firstName': firstName,
      'lastName': lastName,
      'age': age,
      'gender': gender,
      'email': email,
      'username': username,
      'password': password,
      if (image != null) 'image': image,
    };
  }
}
