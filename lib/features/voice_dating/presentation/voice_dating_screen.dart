import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/constants/app_constants.dart';
import '../../../shared/widgets/futuristic_components.dart';

class VoiceDatingScreen extends StatelessWidget {
  const VoiceDatingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.voiceDating),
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
              const VoiceWaveAnimation(
                isRecording: false,
                size: 150,
              ),
              
              const SizedBox(height: 40),
              
              HolographicText(
                text: 'Voice Dating',
                style: Theme.of(context).textTheme.displayMedium,
              ),
              
              const SizedBox(height: 20),
              
              Text(
                'Where conversations come first\nNo photos, just authentic voices',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: AppTheme.neonCyan.withOpacity(0.8),
                ),
              ),
              
              const SizedBox(height: 60),
              
              NeonButton(
                text: 'Start Conversation',
                icon: Icons.mic,
                color: AppTheme.neonCyan,
                onPressed: () {
                  // TODO: Implement voice dating logic
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
