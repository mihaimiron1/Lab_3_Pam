import 'package:fitness_app/app/app.dart';
import 'package:fitness_app/features/home/widgets/workout_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import 'helpers/fake_asset_bundle.dart';

/// Runs [body] with a fake HTTP client, so the SVG icons never use the network.
void testApp(String description, WidgetTesterCallback body) {
  testWidgets(description, (tester) {
    return http.runWithClient(
      () => body(tester),
      () => MockClient((request) async {
        return http.Response('<svg viewBox="0 0 24 24"/>', 200);
      }),
    );
  });
}

void main() {
  Future<void> pumpApp(WidgetTester tester, {String? content}) async {
    tester.view.physicalSize = const Size(375, 1400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      FitnessApp(repository: repositoryWith(content ?? realJson)),
    );
  }

  /// Lets the async load finish and the route transition end.
  Future<void> settle(WidgetTester tester) async {
    await tester.pump();
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    await tester.pump(const Duration(seconds: 1));
  }

  testApp('shows Loading, then the home content', (tester) async {
    await pumpApp(tester);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(find.text('Good Morning'), findsNothing);

    await settle(tester);

    expect(find.text('Good Morning'), findsOneWidget);
    expect(find.text('15/20'), findsOneWidget);
    expect(find.text('Massive Upper Body'), findsOneWidget);
    expect(find.text('Arm Strengthening'), findsOneWidget);
    expect(find.text('Cardio Training'), findsOneWidget);
    expect(find.text('Pro'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testApp('shows Error and retries', (tester) async {
    await pumpApp(tester, content: '{ not json');
    await settle(tester);

    expect(find.text('Something went wrong'), findsOneWidget);
    await tester.tap(find.text('Try again'));
    await settle(tester);
    expect(find.text('Something went wrong'), findsOneWidget);
  });

  testApp('filter chips reach the Empty state and recover', (tester) async {
    await pumpApp(tester);
    await settle(tester);

    await tester.tap(find.text('Pilates'));
    await tester.pump();
    expect(find.text('No workouts found'), findsOneWidget);
    expect(find.text('Good Morning'), findsOneWidget);

    await tester.tap(find.text('Clear filters'));
    await tester.pump();
    expect(find.text('Arm Strengthening'), findsOneWidget);
  });

  testApp('search narrows the list and can be cleared', (tester) async {
    await pumpApp(tester);
    await settle(tester);

    await tester.enterText(find.byType(TextField), 'cardio');
    await tester.pump();
    expect(find.text('Cardio Training'), findsOneWidget);
    expect(find.text('Arm Strengthening'), findsNothing);

    await tester.tap(find.byTooltip('Clear search'));
    await tester.pump();
    expect(find.text('Arm Strengthening'), findsOneWidget);
    expect(
      tester.widget<TextField>(find.byType(TextField)).controller?.text,
      isEmpty,
    );
  });

  testApp('sort menu reorders the cards', (tester) async {
    await pumpApp(tester);
    await settle(tester);

    await tester.tap(find.byTooltip('Sort workouts'));
    await settle(tester);
    await tester.tap(find.text('Name (A-Z)'));
    await settle(tester);

    final arm = tester.getTopLeft(find.text('Arm Strengthening'));
    final cardio = tester.getTopLeft(find.text('Cardio Training'));
    expect(arm.dx, lessThan(cardio.dx));
  });

  testApp('favorites toggle on the card and filter the list', (tester) async {
    await pumpApp(tester);
    await settle(tester);

    await tester.tap(find.byTooltip('Add to favorites').first);
    await tester.pump();
    expect(find.byTooltip('Remove from favorites'), findsOneWidget);

    await tester.tap(find.byTooltip('Show favorites only'));
    await tester.pump();
    expect(find.byTooltip('Remove from favorites'), findsOneWidget);
    expect(find.text('Arm Strengthening'), findsNothing);
  });

  testApp('card opens the gym details, and reserve is confirmed', (
    tester,
  ) async {
    await pumpApp(tester);
    await settle(tester);

    await tester.tap(find.widgetWithText(WorkoutCard, 'Arm Strengthening'));
    await settle(tester);

    expect(find.text('Mid City Gym Training'), findsOneWidget);
    expect(find.text('California, New York'), findsOneWidget);
    expect(find.text('(1,232 reviews)'), findsOneWidget);
    expect(find.text('Showers'), findsOneWidget);
    expect(find.text('Lockers'), findsOneWidget);
    expect(find.textContaining(r'$69.00', findRichText: true), findsOneWidget);

    await tester.tap(find.text(' Read more'));
    await tester.pump();
    expect(find.text(' Read less'), findsOneWidget);

    await tester.tap(find.text('Reserve'));
    await tester.pump();
    expect(find.text('Reserved'), findsOneWidget);
    expect(
      find.text('Reservation confirmed at Mid City Gym Training'),
      findsOneWidget,
    );

    await tester.tap(find.byTooltip('Back'));
    await settle(tester);
    expect(find.text('Good Morning'), findsOneWidget);
  });

  testApp('See All opens the full lists', (tester) async {
    await pumpApp(tester);
    await settle(tester);

    await tester.tap(find.text('See All').last);
    await settle(tester);
    expect(find.byType(BackButton), findsOneWidget);
    expect(find.text('Cardio Training'), findsOneWidget);

    await tester.tap(find.byType(BackButton));
    await settle(tester);

    await tester.tap(find.text('See All').first);
    await settle(tester);
    expect(find.text('Strong & Fit'), findsOneWidget);
  });
}
