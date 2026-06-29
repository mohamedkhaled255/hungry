class UserModel {
  final String name;
  final String email;

  final String? image;
  final String? token;
  final String? visa;
  final String? address;

  UserModel({
    required this.name,
    required this.email,

    this.image,
    this.token,
    this.visa,
    this.address,
  });

  factory UserModel.fromJson(json) {
    return UserModel(
      name: json['name'] ,
      email: json['email'] ,
      image: json['image'] ,
      token: json['token'] ,
      address: json['address']??"not found" ,
      visa: json['Visa'] ,
    );
  }
}
