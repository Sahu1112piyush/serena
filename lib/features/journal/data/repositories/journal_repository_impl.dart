import 'package:hive_flutter/hive_flutter.dart';
import '../../domain/models/journal_entry.dart';

abstract class JournalRepository {
  List<JournalEntry> getEntries();
  Future<void> addEntry(JournalEntry entry);
}

class JournalRepositoryImpl implements JournalRepository {
  final Box<JournalEntry> _box;

  JournalRepositoryImpl(this._box);

  @override
  List<JournalEntry> getEntries() {
    return _box.values.toList()..sort((a, b) => b.dateTime.compareTo(a.dateTime));
  }

  @override
  Future<void> addEntry(JournalEntry entry) async {
    await _box.put(entry.id, entry);
  }
}
