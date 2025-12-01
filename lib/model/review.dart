import 'package:json_annotation/json_annotation.dart';
import 'package:first_wtf_app/model/user_detail.dart';

part 'review.g.dart';

@JsonSerializable()
class Review {
  final String message;
  final UserDetail user;

  @JsonKey(fromJson: DateTime.parse, toJson: _dateTimeToJson)
  final DateTime date;

  Review({required this.message, required this.user, required this.date});

  factory Review.fromJson(Map<String, dynamic> json) => _$ReviewFromJson(json);

  Map<String, dynamic> toJson() => _$ReviewToJson(this);
}

String _dateTimeToJson(DateTime date) => date.toIso8601String();
