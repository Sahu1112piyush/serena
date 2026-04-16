import 'dart:convert';
import 'package:flutter/services.dart';
import '../../domain/models/ambience.dart';

abstract class AmbienceRepository {
  Future<List<Ambience>> getAmbiences();
}

class AmbienceRepositoryImpl implements AmbienceRepository {
  @override
  Future<List<Ambience>> getAmbiences() async {
    final String response = await rootBundle.loadString('assets/data/ambiences.json');
    final List<dynamic> data = json.decode(response);
    return data.map((e) => Ambience.fromJson(e)).toList();
  }
}
