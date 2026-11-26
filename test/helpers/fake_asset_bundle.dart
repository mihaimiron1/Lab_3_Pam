import 'dart:convert';
import 'dart:io';

import 'package:fitness_app/data/repositories/fitness_repository.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// Serves [content] instead of a real asset. Null behaves like a missing file.
class FakeAssetBundle extends CachingAssetBundle {
  FakeAssetBundle(this.content);

  final String? content;

  @override
  Future<ByteData> load(String key) async {
    final value = content;
    if (value == null) throw FlutterError('Unable to load asset: $key');
    return ByteData.sublistView(Uint8List.fromList(utf8.encode(value)));
  }

  @override
  Future<String> loadString(String key, {bool cache = true}) async {
    final value = content;
    if (value == null) throw FlutterError('Unable to load asset: $key');
    return value;
  }
}

final String realJson = File(
  'assets/data/fitness_data.json',
).readAsStringSync();

FitnessRepository repositoryWith(String? content) {
  return FitnessRepository(
    bundle: FakeAssetBundle(content),
    latency: Duration.zero,
  );
}
