import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/constants/app_constants.dart';
import '../../../shared/widgets/futuristic_components.dart';

class ComplimentsScreen extends StatelessWidget {
  const ComplimentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.compliments),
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
                Icons.favorite,
                size: 150,
                color: AppTheme.holographicPink,
              ),
              
              const SizedBox(height: 40),
              
              HolographicText(
                text: 'Kind Words',
                style: Theme.of(context).textTheme.displayMedium,
              ),
              
              const SizedBox(height: 20),
              
              Text(
                'Spread anonymous kindness\nBrighten someone\'s day with genuine compliments',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: AppTheme.neonCyan.withOpacity(0.8),
                ),
              ),
              
              const SizedBox(height: 60),
              
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  NeonButton(
                    text: 'Send Kindness',
                    icon: Icons.send,
                    color: AppTheme.holographicPink,
                    onPressed: () {
                      // TODO: Implement send compliment
                    },
                  ),
                  
                  NeonButton(
                    text: 'Receive Love',
                    icon: Icons.inbox,
                    color: AppTheme.holographicPink,
                    onPressed: () {
                      // TODO: Implement receive compliments
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
