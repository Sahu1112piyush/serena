import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:uuid/uuid.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../../data/repositories/journal_repository_impl.dart';
import '../../domain/models/journal_entry.dart';

part 'journal_providers.g.dart';

@riverpod
JournalRepository journalRepository(JournalRepositoryRef ref) {
  final box = Hive.box<JournalEntry>('journal');
  return JournalRepositoryImpl(box);
}

@riverpod
class JournalList extends _$JournalList {
  @override
  List<JournalEntry> build() {
    return ref.watch(journalRepositoryProvider).getEntries();
  }

  Future<void> addEntry({
    required String ambienceTitle,
    required String mood,
    required String note,
  }) async {
    final entry = JournalEntry(
      id: const Uuid().v4(),
      dateTime: DateTime.now(),
      ambienceTitle: ambienceTitle,
      mood: mood,
      note: note,
    );
    
    await ref.read(journalRepositoryProvider).addEntry(entry);
    state = ref.read(journalRepositoryProvider).getEntries();
  }
}
