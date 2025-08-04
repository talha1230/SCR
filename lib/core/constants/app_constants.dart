class AppConstants {
  // App Information
  static const String appName = 'Social Connection Reimagined';
  static const String appVersion = '1.0.0';
  static const String appTagline = 'Voice-First Connections for the Future';
  
  // API Configuration
  static const String baseUrl = 'https://api.socialconnection2050.com';
  static const int requestTimeout = 30000; // 30 seconds
  
  // Audio Configuration
  static const int maxRecordingDuration = 300; // 5 minutes in seconds
  static const int minRecordingDuration = 5; // 5 seconds
  static const String audioFormat = 'aac';
  
  // Feature Limits
  static const int maxDailyConnections = 10;
  static const int maxComplimentsPerDay = 5;
  static const int maxSharedExperiences = 3;
  
  // Age Groups for Intergenerational Connections
  static const Map<String, String> ageGroups = {
    'teens': '13-19',
    'young_adults': '20-29',
    'adults': '30-49',
    'middle_aged': '50-69',
    'seniors': '70+',
  };
  
  // Interest Categories
  static const List<String> interestCategories = [
    'Technology',
    'Arts & Culture',
    'Science',
    'Sports & Fitness',
    'Music',
    'Literature',
    'Travel',
    'Cooking',
    'Philosophy',
    'History',
    'Nature',
    'Gaming',
    'Innovation',
    'Wellness',
    'Learning',
  ];
  
  // Animation Durations
  static const Duration shortAnimation = Duration(milliseconds: 200);
  static const Duration mediumAnimation = Duration(milliseconds: 500);
  static const Duration longAnimation = Duration(milliseconds: 1000);
  
  // UI Constants
  static const double borderRadius = 20.0;
  static const double cardElevation = 8.0;
  static const double iconSize = 24.0;
  static const double padding = 16.0;
  static const double margin = 8.0;
  
  // Storage Keys
  static const String userProfileKey = 'user_profile';
  static const String settingsKey = 'app_settings';
  static const String connectionsKey = 'connections';
  static const String audioFilesKey = 'audio_files';
}

class AppStrings {
  // Navigation
  static const String home = 'Home';
  static const String voiceDating = 'Voice Dating';
  static const String intergenerational = 'Wisdom Exchange';
  static const String friendFinder = 'Friend Finder';
  static const String compliments = 'Kind Words';
  static const String sharedExperiences = 'Sync Moments';
  
  // Voice Dating
  static const String startConversation = 'Start Conversation';
  static const String recordMessage = 'Record Your Voice';
  static const String playMessage = 'Listen to Message';
  static const String sendMessage = 'Send Message';
  
  // Intergenerational
  static const String connectWithWisdom = 'Connect with Wisdom';
  static const String shareYourEnergy = 'Share Your Energy';
  static const String bridgeGenerations = 'Bridge Generations';
  
  // Friend Finder
  static const String findYourTribe = 'Find Your Tribe';
  static const String discoverFriends = 'Discover Friends';
  static const String sharedInterests = 'Shared Interests';
  
  // Compliments
  static const String sendCompliment = 'Send Kind Words';
  static const String receiveCompliment = 'Receive Positivity';
  static const String anonymousKindness = 'Anonymous Kindness';
  
  // Shared Experiences
  static const String createExperience = 'Create Experience';
  static const String joinExperience = 'Join Experience';
  static const String syncMoments = 'Sync Moments';
  
  // Common
  static const String loading = 'Loading...';
  static const String error = 'Something went wrong';
  static const String retry = 'Retry';
  static const String cancel = 'Cancel';
  static const String save = 'Save';
  static const String next = 'Next';
  static const String back = 'Back';
  static const String done = 'Done';
  static const String skip = 'Skip';
}
