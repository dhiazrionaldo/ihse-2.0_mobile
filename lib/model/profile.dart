class ProfileModel {
  String? id;
  String? email;
  String? userName;
  int? categoryId;
  String? categoryName;

  ProfileModel({
    this.id,
    this.email,
    this.userName,
    this.categoryId,
    this.categoryName,
  });

  ProfileModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    email = json['email'];
    userName = json['userName'];
    categoryId = json['categoryId'];
    categoryName = json['categoryName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['email'] = email;
    data['userName'] = userName;
    data['categoryId'] = categoryId;
    data['categoryName'] = categoryName;

    return data;
  }
}
