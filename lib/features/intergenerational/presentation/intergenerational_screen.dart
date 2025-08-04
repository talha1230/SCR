import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/constants/app_constants.dart';
import '../../../shared/widgets/futuristic_components.dart';

class IntergenerationalScreen extends StatelessWidget {
  const IntergenerationalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.intergenerational),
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
                Icons.people_alt,
                size: 150,
                color: AppTheme.quantumGreen,
              ),
              
              const SizedBox(height: 40),
              
              HolographicText(
                text: 'Wisdom Exchange',
                style: Theme.of(context).textTheme.displayMedium,
              ),
              
              const SizedBox(height: 20),
              
              Text(
                'Bridge generations through meaningful connections\nYoung energy meets seasoned wisdom',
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
                    text: 'Share Wisdom',
                    icon: Icons.school,
                    color: AppTheme.quantumGreen,
                    onPressed: () {
                      // TODO: Implement wisdom sharing
                    },
                  ),
                  
                  NeonButton(
                    text: 'Learn & Listen',
                    icon: Icons.hearing,
                    color: AppTheme.quantumGreen,
                    onPressed: () {
                      // TODO: Implement learning mode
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
