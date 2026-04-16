import 'package:hive/hive.dart';

part 'journal_entry.g.dart';

@HiveType(typeId: 0)
class JournalEntry extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final DateTime dateTime;

  @HiveField(2)
  final String ambienceTitle;

  @HiveField(3)
  final String mood;

  @HiveField(4)
  final String note;

  JournalEntry({
    required this.id,
    required this.dateTime,
    required this.ambienceTitle,
    required this.mood,
    required this.note,
  });
}
