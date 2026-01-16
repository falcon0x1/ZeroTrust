/// Model for security tips in the Security Coach
class SecurityTipModel {
  final String id;
  final String title;
  final String shortDescription;
  final String detailedAdvice;
  final String iconName;
  final String difficulty;
  bool isCompleted;

  SecurityTipModel({
    required this.id,
    required this.title,
    required this.shortDescription,
    required this.detailedAdvice,
    required this.iconName,
    this.difficulty = 'Easy',
    this.isCompleted = false,
  });

  /// Convert to JSON for storage
  Map<String, dynamic> toJson() {
    return {'id': id, 'isCompleted': isCompleted};
  }

  /// Create a copy with updated completion status
  SecurityTipModel copyWith({bool? isCompleted}) {
    return SecurityTipModel(
      id: id,
      title: title,
      shortDescription: shortDescription,
      detailedAdvice: detailedAdvice,
      iconName: iconName,
      difficulty: difficulty,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}

/// Predefined security tips
class SecurityTips {
  static List<SecurityTipModel> getAll() {
    return [
      SecurityTipModel(
        id: 'enable_2fa',
        title: 'Enable Two-Factor Authentication (2FA)',
        shortDescription: 'Add an extra layer of security to your accounts',
        detailedAdvice:
            '''Two-factor authentication adds a second step to your login process. Even if someone gets your password, they can't access your account without the second factor.

How to enable:
• Go to your account security settings
• Look for "Two-Factor Authentication" or "2FA"
• Choose authentication app (recommended) or SMS
• Follow the setup instructions
• Save backup codes in a secure place

Recommended apps: Google Authenticator, Authy, Microsoft Authenticator''',
        iconName: 'security',
        difficulty: 'Easy',
      ),
      SecurityTipModel(
        id: 'password_manager',
        title: 'Use a Password Manager',
        shortDescription: 'Store unique, strong passwords for every account',
        detailedAdvice:
            '''A password manager generates and stores unique, complex passwords for all your accounts. You only need to remember one master password.

Benefits:
• Unique passwords for every site
• Automatically generated strong passwords
• Secure encrypted storage
• Auto-fill login forms
• Sync across devices

Recommended options: Bitwarden (free), 1Password, LastPass, Dashlane''',
        iconName: 'lock',
        difficulty: 'Easy',
      ),
      SecurityTipModel(
        id: 'avoid_public_wifi',
        title: 'Avoid Public Wi-Fi for Sensitive Tasks',
        shortDescription: 'Public networks can expose your data to attackers',
        detailedAdvice:
            '''Public Wi-Fi networks are often unencrypted and can be monitored by attackers. Never access sensitive accounts on public networks.

Safe practices:
• Use mobile data for banking/email
• Use a VPN if you must use public Wi-Fi
• Never access financial accounts on public networks
• Disable auto-connect to open networks
• Forget networks after use

If you must use public Wi-Fi, use a reputable VPN service.''',
        iconName: 'wifi',
        difficulty: 'Medium',
      ),
      SecurityTipModel(
        id: 'software_updates',
        title: 'Keep Software Updated',
        shortDescription: 'Updates often contain critical security patches',
        detailedAdvice:
            '''Security vulnerabilities are discovered regularly. Updates patch these holes before attackers can exploit them.

What to update:
• Operating system (Windows, macOS, iOS, Android)
• Web browsers (Chrome, Firefox, Safari)
• Apps on your phone and computer
• Router firmware
• Smart home devices

Enable automatic updates when possible, and never ignore update notifications.''',
        iconName: 'system_update',
        difficulty: 'Easy',
      ),
      SecurityTipModel(
        id: 'review_permissions',
        title: 'Review App Permissions Regularly',
        shortDescription: 'Limit what data apps can access',
        detailedAdvice:
            '''Apps often request more permissions than they need. Regularly review and revoke unnecessary access.

Check permissions for:
• Camera and microphone access
• Location tracking
• Contact list access
• Storage/files access
• Background activity

On iOS: Settings → Privacy & Security
On Android: Settings → Apps → Permissions

If an app doesn't need a permission for its core function, revoke it.''',
        iconName: 'admin_panel_settings',
        difficulty: 'Medium',
      ),
      SecurityTipModel(
        id: 'strong_passwords',
        title: 'Use Strong, Unique Passwords',
        shortDescription: 'Never reuse passwords across accounts',
        detailedAdvice:
            '''Weak or reused passwords are the #1 cause of account breaches. Each account needs a unique, strong password.

Strong password requirements:
• At least 12 characters
• Mix of uppercase, lowercase, numbers, symbols
• No personal information (birthdays, names)
• No common words or patterns
• Unique for every account

Use a password manager to generate and store these passwords. Never write them down or share them.''',
        iconName: 'password',
        difficulty: 'Easy',
      ),
    ];
  }
}
