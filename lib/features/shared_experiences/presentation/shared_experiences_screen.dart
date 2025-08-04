import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/constants/app_constants.dart';
import '../../../shared/widgets/futuristic_components.dart';

class SharedExperiencesScreen extends StatelessWidget {
  const SharedExperiencesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.sharedExperiences),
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
                Icons.sync,
                size: 150,
                color: AppTheme.plasmaOrange,
              ),
              
              const SizedBox(height: 40),
              
              HolographicText(
                text: 'Sync Moments',
                style: Theme.of(context).textTheme.displayMedium,
              ),
              
              const SizedBox(height: 20),
              
              Text(
                'Create synchronized experiences\nShare moments together, even when apart',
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
                    text: 'Create Experience',
                    icon: Icons.add_circle,
                    color: AppTheme.plasmaOrange,
                    onPressed: () {
                      // TODO: Implement create experience
                    },
                  ),
                  
                  NeonButton(
                    text: 'Join Experience',
                    icon: Icons.group,
                    color: AppTheme.plasmaOrange,
                    onPressed: () {
                      // TODO: Implement join experience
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
