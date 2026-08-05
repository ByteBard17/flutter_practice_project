class UserModel {
  final String id;
  final String email;
  final String? firstName;
  final String? lastName;
  final String? mobile;
  final String? createdDate;

  UserModel({
    required this.id,
    required this.email,
    this.firstName,
    this.lastName,
    this.mobile, this.createdDate,
  });
  String get fullname{
    return '$firstName $lastName';
  }

  factory UserModel.fromJson(Map<String,dynamic> jsonData){
    return UserModel(
      id:  jsonData['_id']?? '', 
      email: jsonData['email']?? '',
      firstName: jsonData['firstName'],
      lastName: jsonData['lastName'],
      mobile: jsonData['mobile'],
      createdDate: jsonData['createdDate']
    ) ;
  }

  Map<String,dynamic> toJson(){
    return {
      "id": id,
      "email": email,
      "firstName":firstName,
      "lastName":lastName,
      "mobile":mobile,
    };
  }


}
