import 'package:fitness_app/core/theme/app_colors.dart';
import 'package:fitness_app/data/models/todays_challenge.dart';
import 'package:flutter/material.dart';

class ChallengeCard extends StatelessWidget {
  const ChallengeCard({super.key, required this.challenge});

  final TodaysChallenge challenge;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Container(
      height: 83,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: AppColors.dark,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  challenge.title,
                  style: textTheme.bodyMedium?.copyWith(
                    color: AppColors.textHint,
                  ),
                ),
                Text(
                  challenge.activity,
                  style: textTheme.titleMedium?.copyWith(color: Colors.white),
                ),
              ],
            ),
          ),
          _ProgressRing(challenge: challenge),
        ],
      ),
    );
  }
}

class _ProgressRing extends StatelessWidget {
  const _ProgressRing({required this.challenge});

  final TodaysChallenge challenge;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: 50,
      child: Stack(
        fit: StackFit.expand,
        children: [
          CircularProgressIndicator(
            value: challenge.progress,
            strokeWidth: 5,
            strokeCap: StrokeCap.round,
            color: AppColors.primary,
            backgroundColor: AppColors.darkTrack,
          ),
          Center(
            child: Text(
              '${challenge.completed}/${challenge.total}',
              style: Theme.of(
                context,
              ).textTheme.labelMedium?.copyWith(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}
