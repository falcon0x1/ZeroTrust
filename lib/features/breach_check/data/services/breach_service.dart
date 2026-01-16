import '../models/breach_model.dart';

/// Service for checking email breaches
/// Uses mock data for demo, ready for API integration
class BreachService {
  /// Mock breach database for demonstration
  static final List<BreachModel> _mockBreaches = [
    BreachModel(
      name: 'LinkedIn',
      domain: 'linkedin.com',
      breachDate: DateTime(2021, 6, 22),
      dataClasses: [
        'Email addresses',
        'Passwords',
        'Phone numbers',
        'Geographic locations',
      ],
      description:
          'In June 2021, LinkedIn was target of a data scraping operation affecting 700M users.',
      pwnCount: 700000000,
    ),
    BreachModel(
      name: 'Adobe',
      domain: 'adobe.com',
      breachDate: DateTime(2013, 10, 4),
      dataClasses: [
        'Email addresses',
        'Passwords',
        'Usernames',
        'Password hints',
      ],
      description: 'In October 2013, 153 million Adobe accounts were breached.',
      pwnCount: 153000000,
    ),
    BreachModel(
      name: 'Dropbox',
      domain: 'dropbox.com',
      breachDate: DateTime(2012, 7, 1),
      dataClasses: ['Email addresses', 'Passwords'],
      description:
          'In mid-2012, Dropbox suffered a data breach exposing credentials.',
      pwnCount: 68648009,
    ),
    BreachModel(
      name: 'Canva',
      domain: 'canva.com',
      breachDate: DateTime(2019, 5, 24),
      dataClasses: [
        'Email addresses',
        'Usernames',
        'Names',
        'Geographic locations',
      ],
      description:
          'In May 2019, the graphic design tool Canva suffered a data breach.',
      pwnCount: 137000000,
    ),
    BreachModel(
      name: 'Twitter',
      domain: 'twitter.com',
      breachDate: DateTime(2022, 1, 1),
      dataClasses: ['Email addresses', 'Phone numbers', 'Usernames'],
      description:
          'In early 2022, Twitter data was exposed through an API vulnerability.',
      pwnCount: 200000000,
    ),
    BreachModel(
      name: 'MyFitnessPal',
      domain: 'myfitnesspal.com',
      breachDate: DateTime(2018, 2, 1),
      dataClasses: [
        'Email addresses',
        'Passwords',
        'Usernames',
        'IP addresses',
      ],
      description:
          'In February 2018, the diet and exercise app suffered a massive breach.',
      pwnCount: 143606147,
    ),
  ];

  /// Simulate API call delay
  Future<void> _simulateNetworkDelay() async {
    await Future.delayed(const Duration(milliseconds: 1500));
  }

  /// Check if an email has been involved in any breaches
  /// Returns a list of breaches where the email was found
  Future<List<BreachModel>> checkEmail(String email) async {
    await _simulateNetworkDelay();

    // Validate email format
    if (!_isValidEmail(email)) {
      throw Exception('Invalid email format');
    }

    // For demo: Simulate finding breaches based on email patterns
    // In production, this would call an actual API
    final breaches = <BreachModel>[];

    // Simulate finding some breaches for demonstration
    // Real API would check the email against actual breach database
    final emailHash = email.hashCode;
    final numBreaches = (emailHash.abs() % 5) + 1; // 1-5 breaches

    for (int i = 0; i < numBreaches && i < _mockBreaches.length; i++) {
      breaches.add(_mockBreaches[i]);
    }

    return breaches;
  }

  /// Validate email format
  bool _isValidEmail(String email) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
  }

  /// Get all available mock breaches (for testing)
  List<BreachModel> getAllMockBreaches() => List.from(_mockBreaches);
}
