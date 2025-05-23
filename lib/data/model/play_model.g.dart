// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'play_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PlayModel _$PlayModelFromJson(Map<String, dynamic> json) => PlayModel(
  cpid: (json['cpid'] as num).toInt(),
  num1: json['num1'] as String,
  num2: json['num2'] as String?,
  price: (json['price'] as num).toDouble(),
  quantity: (json['quantity'] as num).toInt(),
  detail: json['detail'] as String,
  ord: (json['ord'] as num).toInt(),
  cnm: json['cnm'] as String?,
);

Map<String, dynamic> _$PlayModelToJson(PlayModel instance) => <String, dynamic>{
  'cpid': instance.cpid,
  'num1': instance.num1,
  'num2': instance.num2,
  'price': instance.price,
  'quantity': instance.quantity,
  'detail': instance.detail,
  'ord': instance.ord,
  'cnm': instance.cnm,
};
