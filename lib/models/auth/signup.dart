class UserData {
  String fullName;
  String whatsAppNo;
  String password;
  String dateOfBirth;
  String location;
  String gender;
  String profileImage;
  String email;
  String? id;

  UserData({
     this.id,
    required this.fullName,
    required this.whatsAppNo,
    required this.password,
    required this.dateOfBirth,
    required this.location,
    required this.gender,
    required this.profileImage,
    required this .email,
  });

  factory UserData.fromJson(Map<String, dynamic> json) {
    return UserData(
      id:json['id'],
      fullName: json['fullName'],
      whatsAppNo: json['whatsAppNo'],
      password: json['password'],
      dateOfBirth: json['dateOfBirth'],
      location: json['location'],
      gender: json['gender'],
      profileImage: json['profileImage'], email: json['email'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'fullName': fullName,
      'whatsAppNo': whatsAppNo,
      'password': password,
      'dateOfBirth': dateOfBirth.toString(),
      'location': location,
      'gender': gender,
      'profileImage': profileImage,
      'email': email,
    };
  }
}