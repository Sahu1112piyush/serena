// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ambience.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AmbienceImpl _$$AmbienceImplFromJson(Map<String, dynamic> json) =>
    _$AmbienceImpl(
      id: json['id'] as String,
      title: json['title'] as String,
      tag: json['tag'] as String,
      durationSeconds: (json['durationSeconds'] as num).toInt(),
      imagePath: json['imagePath'] as String,
      audioPath: json['audioPath'] as String,
      description: json['description'] as String,
      recipeChips: (json['recipeChips'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$$AmbienceImplToJson(_$AmbienceImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'tag': instance.tag,
      'durationSeconds': instance.durationSeconds,
      'imagePath': instance.imagePath,
      'audioPath': instance.audioPath,
      'description': instance.description,
      'recipeChips': instance.recipeChips,
    };
