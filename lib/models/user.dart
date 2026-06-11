
class User {
  int id;
  String type;
  bool isSuperAdmin;
  String firstName;
  String lastName;
  String otherNames;
  String fullName;
  String email;
  String phoneNumber;
  String identificationNumber;
  String birthDate;
  String avatar;
  String scopeId;


  User(this.id, this.type, this.isSuperAdmin, this.firstName, this.lastName,
      this.otherNames, this.fullName, this.email, this.phoneNumber,
      this.identificationNumber, this.birthDate, this.avatar, this.scopeId);


  factory User.fromJson(Map<String, dynamic> parsedJson){
    return User(
        parsedJson['id'],
        parsedJson['TYPE'].toString(),
        parsedJson['isSuperAdmin'],
        parsedJson['firstName'].toString(),
        parsedJson['lastName'].toString(),
        parsedJson['otherNames'].toString(),
        parsedJson['fullName'].toString(),
        parsedJson['email'].toString(),
        parsedJson['phoneNumber'].toString(),
        parsedJson['identificationNumber'].toString(),
        parsedJson['birthDate'].toString(),
        parsedJson['avatar'].toString(),
        parsedJson['scopeId'].toString(),
    );
  }

}
