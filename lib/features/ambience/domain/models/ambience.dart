import 'package:freezed_annotation/freezed_annotation.dart';

part 'ambience.freezed.dart';
part 'ambience.g.dart';

@freezed
class Ambience with _$Ambience {
  const factory Ambience({
    required String id,
    required String title,
    required String tag,
    required int durationSeconds,
    required String imagePath,
    required String audioPath,
    required String description,
    required List<String> recipeChips,
  }) = _Ambience;

  factory Ambience.fromJson(Map<String, dynamic> json) => _$AmbienceFromJson(json);
}
