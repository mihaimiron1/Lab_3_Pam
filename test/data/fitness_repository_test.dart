import 'package:fitness_app/data/repositories/fitness_repository.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/fake_asset_bundle.dart';

void main() {
  test('parses the home page from the bundled JSON', () async {
    final page = await repositoryWith(realJson).fetchHomePage();

    expect(page.header.greeting, 'Good Morning');
    expect(page.header.hasUnreadNotifications, isTrue);
    expect(page.todaysChallenge.progress, 0.75);
    expect(page.featuredPlans.map((plan) => plan.title), [
      'Massive Upper Body',
      'Strong & Fit',
    ]);
    expect(page.filters, hasLength(5));
    expect(page.workouts.map((workout) => workout.id), [
      'wp001',
      'wp002',
      'wp003',
    ]);
    expect(page.workouts[0].proIconUrl, isNull);
    expect(page.workouts[1].proIconUrl, isNotNull);
  });

  test('parses the gym details from the bundled JSON', () async {
    final page = await repositoryWith(realJson).fetchGymDetails();

    expect(page.gym.name, 'Mid City Gym Training');
    expect(page.gym.rating, 4.5);
    expect(page.gym.reviewCountLabel, '1,232');
    expect(page.gym.amenities, hasLength(2));
    expect(page.gym.pricing.priceLabel, r'$69.00');
    expect(page.gym.pricing.periodLabel, '/week');
    expect(page.reserveLabel, 'Reserve');
  });

  test('wraps a missing asset, bad JSON and wrong fields', () async {
    for (final content in [null, '{ not json', '{"fitnessHomePage": {}}']) {
      await expectLater(
        repositoryWith(content).fetchHomePage(),
        throwsA(isA<FitnessDataException>()),
      );
    }
  });
}
