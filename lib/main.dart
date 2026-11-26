import 'package:fitness_app/app/app.dart';
import 'package:fitness_app/data/repositories/fitness_repository.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(FitnessApp(repository: FitnessRepository()));
}
