import 'package:json_annotation/json_annotation.dart';

part 'user_detail.g.dart';

@JsonSerializable()
class UserDetail {
  final String id;
  final String name;
  final String email;
  final String avatar;

  UserDetail({
    required this.id,
    required this.name,
    required this.email,
    required this.avatar,
  });

  factory UserDetail.fromJson(Map<String, dynamic> json) =>
      _$UserDetailFromJson(json);

  Map<String, dynamic> toJson() => _$UserDetailToJson(this);
}
