// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LoginData _$LoginDataFromJson(Map<String, dynamic> json) => LoginData(
  firstName: json['first_name'] as String,
  lastName: json['last_name'] as String,
  token: json['token'] as String,
);

Map<String, dynamic> _$LoginDataToJson(LoginData instance) => <String, dynamic>{
  'first_name': instance.firstName,
  'last_name': instance.lastName,
  'token': instance.token,
};
