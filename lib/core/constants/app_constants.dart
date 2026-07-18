/// App-wide constants for StayAI
class AppConstants {
  AppConstants._();

  // App Info
  static const String appName = 'StayAI';
  static const String appTagline = 'Stay Smart, Live Better';
  static const String appVersion = '1.0.0';

  // API Base URLs
  static const String baseUrl = 'https://api.stayai.in/v1';
  static const String aiBaseUrl = 'https://ai.stayai.in/v1';

  // Firebase Collections
  static const String usersCollection = 'users';
  static const String propertiesCollection = 'properties';
  static const String roommatesCollection = 'roommates';
  static const String chatsCollection = 'chats';
  static const String messagesCollection = 'messages';
  static const String rentCollection = 'rents';
  static const String notificationsCollection = 'notifications';
  static const String verificationsCollection = 'verifications';
  static const String complaintsCollection = 'complaints';
  static const String bookingsCollection = 'bookings';
  static const String reviewsCollection = 'reviews';
  static const String pgCollection = 'pg_management';

  // Shared Preferences Keys
  static const String prefThemeMode = 'theme_mode';
  static const String prefLanguage = 'language';
  static const String prefOnboardingDone = 'onboarding_done';
  static const String prefUserId = 'user_id';
  static const String prefUserRole = 'user_role';
  static const String prefAuthToken = 'auth_token';
  static const String prefFcmToken = 'fcm_token';

  // Pagination
  static const int pageSize = 10;
  static const int maxImageUpload = 10;

  // Timeouts
  static const int connectTimeout = 30000;
  static const int receiveTimeout = 30000;

  // Razorpay
  static const String razorpayKey = 'rzp_test_YOUR_KEY_HERE';

  // Google Maps
  static const String googleMapsApiKey = 'YOUR_GOOGLE_MAPS_API_KEY';

  // User Roles
  static const String roleTenant = 'tenant';
  static const String roleOwner = 'owner';
  static const String rolePgManager = 'pg_manager';
  static const String roleAdmin = 'admin';

  // Property Types
  static const List<String> propertyTypes = [
    'Hostel',
    'PG',
    'Flat',
    'Shared Room',
    'Private Room',
    'Studio',
    'Villa',
  ];

  // Amenities
  static const List<String> amenities = [
    'WiFi',
    'AC',
    'Parking',
    'Gym',
    'Swimming Pool',
    'CCTV',
    'Security',
    'Power Backup',
    'Laundry',
    'Kitchen',
    'Meals',
    'TV',
    'Geyser',
    'Balcony',
    'Garden',
    'Lift',
    'Housekeeping',
    'Water Purifier',
  ];

  // Gender Preferences
  static const List<String> genderPreferences = [
    'Male',
    'Female',
    'Any',
  ];

  // Occupancy Types
  static const List<String> occupancyTypes = [
    'Single',
    'Double',
    'Triple',
    'Dormitory',
  ];

  // Verification Status
  static const String verificationPending = 'pending';
  static const String verificationApproved = 'approved';
  static const String verificationRejected = 'rejected';

  // Payment Status
  static const String paymentPending = 'pending';
  static const String paymentCompleted = 'completed';
  static const String paymentFailed = 'failed';
  static const String paymentOverdue = 'overdue';

  // Animation Durations
  static const Duration shortAnimation = Duration(milliseconds: 200);
  static const Duration mediumAnimation = Duration(milliseconds: 400);
  static const Duration longAnimation = Duration(milliseconds: 600);
  static const Duration splashDuration = Duration(seconds: 3);
}
