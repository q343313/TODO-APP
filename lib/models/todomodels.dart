



class TodoModels {

  final int?userid;
  final String dof;
  final String phone;
  final String contrycode;
  final String bio;
  final String gender;
  final String username;
  final String userimages;
  final String usercategry;
  final int userage;
  final String datetime;
  final String useraddress;
  final String email;

  TodoModels({
   required this.username,
    this.userid,
    required this.phone,
    required this.datetime,
    required this.dof,
    required this.bio,
    required this.contrycode,
    required this.gender,
    required this.useraddress,
    required this.userage,
    required this.usercategry,
    required this.userimages,
    required this.email
});

  TodoModels.fromJson(Map<String,dynamic>json):
      userimages = json["userimages"],
        userid = json["userid"],
       dof = json["dof"],
       phone = json["phone"],
       contrycode = json["contrycode"],
       bio = json["bio"],
       gender = json["gender"],
        username = json["username"],
      usercategry = json["usercategry"],
       userage = json["userage"],
       datetime = json["datetime"],
      useraddress= json["useraddress"],
  email = json["email"];


  TodoModels.fromMap(Map<String,dynamic>map):
        userimages = map["userimages"],
        userid = map["userid"],
        dof = map["dof"],
        phone = map["phone"],
        contrycode = map["contrycode"],
        bio = map["bio"],
        gender = map["gender"],
        username = map["username"],
        usercategry = map["usercategry"],
        userage = map["userage"],
        datetime = map["datetime"],
        useraddress= map["useraddress"],
  email = map["email"];

  Map<String,dynamic>ToMap(){
    return {
      "dof":dof,
      "userid":userid,
      "useraddress":useraddress,
      "datetime":datetime,
      "userage":userage,
      "usercategry":usercategry,
      "username":username,
      "userimages":userimages,
      "bio":bio,
      "gender":gender,
      "phone":phone,
      "contrycode":contrycode,
      "email":email
    };
  }
}