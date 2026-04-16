// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'journal_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$journalRepositoryHash() => r'9500bfaff3f261cf928c2cac80b03bab35c54175';

/// See also [journalRepository].
@ProviderFor(journalRepository)
final journalRepositoryProvider =
    AutoDisposeProvider<JournalRepository>.internal(
  journalRepository,
  name: r'journalRepositoryProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$journalRepositoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef JournalRepositoryRef = AutoDisposeProviderRef<JournalRepository>;
String _$journalListHash() => r'6604f41beee9b143d4f81c071cd646e49544d7d8';

/// See also [JournalList].
@ProviderFor(JournalList)
final journalListProvider =
    AutoDisposeNotifierProvider<JournalList, List<JournalEntry>>.internal(
  JournalList.new,
  name: r'journalListProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$journalListHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$JournalList = AutoDisposeNotifier<List<JournalEntry>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
