// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ambience_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$ambienceRepositoryHash() =>
    r'ae84ae4626f31f92399edabec0d1389ef3bf695c';

/// See also [ambienceRepository].
@ProviderFor(ambienceRepository)
final ambienceRepositoryProvider =
    AutoDisposeProvider<AmbienceRepository>.internal(
  ambienceRepository,
  name: r'ambienceRepositoryProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$ambienceRepositoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef AmbienceRepositoryRef = AutoDisposeProviderRef<AmbienceRepository>;
String _$ambiencesHash() => r'2e4ca3c0ef0bde63b25abdcd414fee7c842d232f';

/// See also [ambiences].
@ProviderFor(ambiences)
final ambiencesProvider = AutoDisposeFutureProvider<List<Ambience>>.internal(
  ambiences,
  name: r'ambiencesProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$ambiencesHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef AmbiencesRef = AutoDisposeFutureProviderRef<List<Ambience>>;
String _$filteredAmbiencesHash() => r'2f6d6a1e8bdf1f8cc14664a3b625d2caaf1b93ee';

/// See also [filteredAmbiences].
@ProviderFor(filteredAmbiences)
final filteredAmbiencesProvider =
    AutoDisposeFutureProvider<List<Ambience>>.internal(
  filteredAmbiences,
  name: r'filteredAmbiencesProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$filteredAmbiencesHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef FilteredAmbiencesRef = AutoDisposeFutureProviderRef<List<Ambience>>;
String _$ambienceSearchHash() => r'ee3147d5e1fc1f409e2eb95111817b1214e72398';

/// See also [AmbienceSearch].
@ProviderFor(AmbienceSearch)
final ambienceSearchProvider =
    AutoDisposeNotifierProvider<AmbienceSearch, String>.internal(
  AmbienceSearch.new,
  name: r'ambienceSearchProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$ambienceSearchHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$AmbienceSearch = AutoDisposeNotifier<String>;
String _$ambienceTagFilterHash() => r'105e45a54d577ca19009737b3f9cefdd410e857f';

/// See also [AmbienceTagFilter].
@ProviderFor(AmbienceTagFilter)
final ambienceTagFilterProvider =
    AutoDisposeNotifierProvider<AmbienceTagFilter, String?>.internal(
  AmbienceTagFilter.new,
  name: r'ambienceTagFilterProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$ambienceTagFilterHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$AmbienceTagFilter = AutoDisposeNotifier<String?>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
