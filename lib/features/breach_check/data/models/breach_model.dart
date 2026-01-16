/// Breach data model representing a data breach record
class BreachModel {
  final String name;
  final String domain;
  final DateTime breachDate;
  final List<String> dataClasses;
  final String description;
  final int pwnCount;
  final bool isVerified;

  BreachModel({
    required this.name,
    required this.domain,
    required this.breachDate,
    required this.dataClasses,
    required this.description,
    required this.pwnCount,
    this.isVerified = true,
  });

  /// Check if passwords were compromised in this breach
  bool get hasPasswordCompromised =>
      dataClasses.any((dc) => dc.toLowerCase().contains('password'));

  /// Check if email was compromised
  bool get hasEmailCompromised =>
      dataClasses.any((dc) => dc.toLowerCase().contains('email'));

  /// Factory constructor for creating from JSON response
  factory BreachModel.fromJson(Map<String, dynamic> json) {
    return BreachModel(
      name: json['Name'] ?? json['name'] ?? 'Unknown',
      domain: json['Domain'] ?? json['domain'] ?? '',
      breachDate:
          DateTime.tryParse(json['BreachDate'] ?? json['breachDate'] ?? '') ??
          DateTime.now(),
      dataClasses: List<String>.from(
        json['DataClasses'] ?? json['dataClasses'] ?? [],
      ),
      description: json['Description'] ?? json['description'] ?? '',
      pwnCount: json['PwnCount'] ?? json['pwnCount'] ?? 0,
      isVerified: json['IsVerified'] ?? json['isVerified'] ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'domain': domain,
      'breachDate': breachDate.toIso8601String(),
      'dataClasses': dataClasses,
      'description': description,
      'pwnCount': pwnCount,
      'isVerified': isVerified,
    };
  }
}
