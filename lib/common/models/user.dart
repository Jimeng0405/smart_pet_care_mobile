import 'package:cloud_firestore/cloud_firestore.dart';

class LoginRequestEntity {
  int? type;
  String? name;
  String? description;
  String? email;
  String? phone;
  String? avatar;
  String? open_id;
  int? online;

  LoginRequestEntity({
    this.type,
    this.name,
    this.description,
    this.email,
    this.phone,
    this.avatar,
    this.open_id,
    this.online,
  });

  // toJson : convert to json
  Map<String, dynamic> toJson() {
    return {
      "type": type,
      "name": name,
      "description": description,
      "email": email,
      "phone": phone,
      "avatar": avatar,
      "open_id": open_id,
      "online": online,
    };
  }
}

//api post response msg
class UserLoginResponseEntity {
  int? code;
  String? msg;
  UserProfile? data;

  UserLoginResponseEntity({this.code, this.msg, this.data});

  // .fromJson : convert to from json to class object
  // factory creates and returns an object, but it can do extra work before creating it.
  // A factory constructor lets the constructor return an object, and that object doesn't necessarily have to be created directly by that constructor.
  factory UserLoginResponseEntity.fromJson(Map<String, dynamic> json) {
    return UserLoginResponseEntity(
      code: json["code"],
      msg: json["msg"],
      data: json["data"] == null ? null : UserProfile.fromJson(json["data"]),
    );
  }
}

// login result
class UserProfile {
  String? access_token;
  String? token;
  String? open_id;
  String? name;
  String? email;
  String? phone;
  String? description;
  String? avatar;
  int? online;
  int? type;

  UserProfile({
    this.access_token,
    this.token,
    this.open_id,
    this.name,
    this.email,
    this.phone,
    this.description,
    this.avatar,
    this.online,
    this.type,
  });

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    // if ((json["access_token"]) == null) {
    //   return UserProfile();
    // }
    return UserProfile(
      access_token: json["access_token"],
      token: json["token"],
      open_id: json["open_id"],
      name: json["name"],
      email: json["email"],
      phone: json["phone"],
      description: json["description"],
      avatar: json["avatar"],
      online: json["online"],
      type: json["type"],
    );
  }

  Map<String, dynamic> toJson() => {
    "access_token": access_token,
    "token": token,
    "open_id": open_id,
    "name": name,
    "email": email,
    "phone": phone,
    "description": description,
    "avatar": avatar,
    "online": online,
    "type": type,
  };
}

class UserData {
  final String? token;
  final String? name;
  final String? avatar;
  final String? description;
  final int? online;

  UserData({this.token, this.name, this.avatar, this.description, this.online});

  // fromFirestore : download Firebase data → Dart object
  factory UserData.fromFirestore(
    // DocumentSnapshot is an object that represents one document's current data from Firestore.
    // DocumentSnapshot : the whole document package
    // Collection → folder
    // Document → one file inside the folder
    // DocumentSnapshot → the file you received from Firebase
    // snapshot.data() → the content inside the file
    DocumentSnapshot<Map<String, dynamic>> snapshot,
    SnapshotOptions? options,
  ) {
    // data() : open the package and take the data
    final data = snapshot.data();
    return UserData(
      token: data?['token'],
      name: data?['name'],
      avatar: data?['avatar'],
      description: data?['description'],
      online: data?['online'],
    );
  }

  // toFireStore : Dart object → upload Firebase data
  Map<String, dynamic> toFirestore() {
    return {
      if (token != null) "token": token,
      if (name != null) "name": name,
      if (avatar != null) "avatar": avatar,
      if (description != null) "description": description,
      if (online != null) "online": online,
    };
  }
}
