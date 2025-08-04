import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/constants/app_constants.dart';
import '../../../shared/widgets/futuristic_components.dart';
import '../../voice_dating/presentation/voice_dating_screen.dart';
import '../../intergenerational/presentation/intergenerational_screen.dart';
import '../../friend_finder/presentation/friend_finder_screen.dart';
import '../../compliments/presentation/compliments_screen.dart';
import '../../shared_experiences/presentation/shared_experiences_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppTheme.voidGradient,
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppConstants.padding),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 40),
                
                // App Header
                Center(
                  child: Column(
                    children: [
                      HolographicText(
                        text: AppConstants.appName,
                        style: Theme.of(context).textTheme.displayLarge,
                        textAlign: TextAlign.center,
                      )
                          .animate()
                          .fadeIn(duration: const Duration(milliseconds: 1500))
                          .slideY(begin: -0.3, end: 0),
                      
                      const SizedBox(height: 8),
                      
                      Text(
                        AppConstants.appTagline,
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: AppTheme.neonCyan.withOpacity(0.8),
                        ),
                        textAlign: TextAlign.center,
                      )
                          .animate()
                          .fadeIn(
                            delay: const Duration(milliseconds: 500),
                            duration: const Duration(milliseconds: 1000),
                          )
                          .slideY(begin: 0.3, end: 0),
                    ],
                  ),
                ),
                
                const SizedBox(height: 60),
                
                // Feature Cards
                ..._buildFeatureCards(context),
                
                const SizedBox(height: 40),
                
                // Footer
                Center(
                  child: Text(
                    'The Future of Human Connection',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppTheme.neonCyan.withOpacity(0.6),
                      fontStyle: FontStyle.italic,
                    ),
                  )
                      .animate()
                      .fadeIn(
                        delay: const Duration(milliseconds: 2000),
                        duration: const Duration(milliseconds: 1000),
                      ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> _buildFeatureCards(BuildContext context) {
    final features = [
      {
        'title': AppStrings.voiceDating,
        'subtitle': 'Conversations come first',
        'icon': Icons.record_voice_over,
        'color': AppTheme.neonCyan,
        'screen': const VoiceDatingScreen(),
      },
      {
        'title': AppStrings.intergenerational,
        'subtitle': 'Bridge generations through wisdom',
        'icon': Icons.people_alt,
        'color': AppTheme.quantumGreen,
        'screen': const IntergenerationalScreen(),
      },
      {
        'title': AppStrings.friendFinder,
        'subtitle': 'Discover meaningful friendships',
        'icon': Icons.group_add,
        'color': AppTheme.electricBlue,
        'screen': const FriendFinderScreen(),
      },
      {
        'title': AppStrings.compliments,
        'subtitle': 'Spread anonymous kindness',
        'icon': Icons.favorite,
        'color': AppTheme.holographicPink,
        'screen': const ComplimentsScreen(),
      },
      {
        'title': AppStrings.sharedExperiences,
        'subtitle': 'Synchronized moments together',
        'icon': Icons.sync,
        'color': AppTheme.plasmaOrange,
        'screen': const SharedExperiencesScreen(),
      },
    ];

    return features.asMap().entries.map((entry) {
      final index = entry.key;
      final feature = entry.value;
      
      return FuturisticCard(
        margin: const EdgeInsets.only(bottom: 20),
        glowEffect: true,
        onTap: () {
          Navigator.push(
            context,
            PageRouteBuilder(
              pageBuilder: (context, animation, secondaryAnimation) =>
                  feature['screen'] as Widget,
              transitionsBuilder: (context, animation, secondaryAnimation, child) {
                return FadeTransition(opacity: animation, child: child);
              },
            ),
          );
        },
        child: Row(
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [
                    feature['color'] as Color,
                    (feature['color'] as Color).withOpacity(0.6),
                  ],
                ),
                boxShadow: [
                  BoxShadow(
                    color: (feature['color'] as Color).withOpacity(0.4),
                    blurRadius: 15,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: Icon(
                feature['icon'] as IconData,
                color: AppTheme.voidBlack,
                size: 28,
              ),
            ),
            
            const SizedBox(width: 20),
            
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    feature['title'] as String,
                    style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                      fontSize: 18,
                      color: feature['color'] as Color,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    feature['subtitle'] as String,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppTheme.neonCyan.withOpacity(0.7),
                    ),
                  ),
                ],
              ),
            ),
            
            Icon(
              Icons.arrow_forward_ios,
              color: (feature['color'] as Color).withOpacity(0.6),
              size: 20,
            ),
          ],
        ),
      )
          .animate()
          .fadeIn(
            delay: Duration(milliseconds: 300 * index),
            duration: const Duration(milliseconds: 800),
          )
          .slideX(begin: 0.3, end: 0);
    }).toList();
  }
}
