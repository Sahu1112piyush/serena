import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/repositories/ambience_repository_impl.dart';
import '../../domain/models/ambience.dart';

part 'ambience_providers.g.dart';

@riverpod
AmbienceRepository ambienceRepository(AmbienceRepositoryRef ref) {
  return AmbienceRepositoryImpl();
}

@riverpod
Future<List<Ambience>> ambiences(AmbiencesRef ref) async {
  return ref.watch(ambienceRepositoryProvider).getAmbiences();
}

@riverpod
class AmbienceSearch extends _$AmbienceSearch {
  @override
  String build() => '';

  void setSearch(String query) => state = query;
}

@riverpod
class AmbienceTagFilter extends _$AmbienceTagFilter {
  @override
  String? build() => null;

  void setTag(String? tag) => state = tag;
}

@riverpod
Future<List<Ambience>> filteredAmbiences(FilteredAmbiencesRef ref) async {
  final allAmbiences = await ref.watch(ambiencesProvider.future);
  final search = ref.watch(ambienceSearchProvider).toLowerCase();
  final tag = ref.watch(ambienceTagFilterProvider);

  return allAmbiences.where((a) {
    final matchesSearch = a.title.toLowerCase().contains(search);
    final matchesTag = tag == null || a.tag == tag;
    return matchesSearch && matchesTag;
  }).toList();
}
