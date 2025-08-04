import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/constants/app_constants.dart';
import '../../../shared/widgets/futuristic_components.dart';

class FriendFinderScreen extends StatelessWidget {
  const FriendFinderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.friendFinder),
        centerTitle: true,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppTheme.voidGradient,
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.group_add,
                size: 150,
                color: AppTheme.electricBlue,
              ),
              
              const SizedBox(height: 40),
              
              HolographicText(
                text: 'Friend Finder',
                style: Theme.of(context).textTheme.displayMedium,
              ),
              
              const SizedBox(height: 20),
              
              Text(
                'Discover meaningful friendships\nBased on shared interests and values',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: AppTheme.neonCyan.withOpacity(0.8),
                ),
              ),
              
              const SizedBox(height: 60),
              
              NeonButton(
                text: 'Find Your Tribe',
                icon: Icons.search,
                color: AppTheme.electricBlue,
                onPressed: () {
                  // TODO: Implement friend finding logic
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
