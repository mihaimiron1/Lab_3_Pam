import 'dart:convert';

import 'package:fitness_app/data/models/gym_details_page_data.dart';
import 'package:fitness_app/data/models/home_page_data.dart';
import 'package:flutter/services.dart';

class FitnessDataException implements Exception {
  const FitnessDataException(this.message);

  final String message;

  @override
  String toString() => 'FitnessDataException: $message';
}

/// Loads the app data asynchronously from the JSON file bundled with the app.
class FitnessRepository {
  FitnessRepository({
    AssetBundle? bundle,
    this.assetPath = 'assets/data/fitness_data.json',
    this.latency = const Duration(milliseconds: 800),
  }) : _bundle = bundle ?? rootBundle;

  final AssetBundle _bundle;
  final String assetPath;

  /// Simulated network delay, so the Loading state is visible.
  final Duration latency;

  Future<HomePageData> fetchHomePage() {
    return _readSection('fitnessHomePage', HomePageData.fromJson);
  }

  Future<GymDetailsPageData> fetchGymDetails() {
    return _readSection('fitnessGymDetailsPage', GymDetailsPageData.fromJson);
  }

  Future<T> _readSection<T>(
    String key,
    T Function(Map<String, dynamic> json) parse,
  ) async {
    await Future<void>.delayed(latency);
    try {
      final content = await _bundle.loadString(assetPath);
      final root = jsonDecode(content) as Map<String, dynamic>;
      return parse(root[key] as Map<String, dynamic>);
    } catch (error, stackTrace) {
      // Missing asset, invalid JSON and wrong field types all end up here.
      Error.throwWithStackTrace(
        FitnessDataException('Could not read "$key": $error'),
        stackTrace,
      );
    }
  }
}
