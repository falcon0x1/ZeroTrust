import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'package:http/http.dart' as http;

class PasswordCheckService {
  static const String _apiUrl = 'https://api.pwnedpasswords.com/range/';

  /// Checks a password using the K-Anonymity model.
  /// Returns the number of times the password has been exposed (0 if safe).
  Future<int> checkPassword(String password) async {
    if (password.isEmpty) return 0;

    // 1. Hash the password (SHA-1)
    final bytes = utf8.encode(password);
    final digest = sha1.convert(bytes);
    final hash = digest.toString().toUpperCase();

    // 2. Split hash (First 5 chars = Prefix, Rest = Suffix)
    final prefix = hash.substring(0, 5);
    final suffixToMatch = hash.substring(5);

    // 3. Query API with Prefix only
    try {
      final response = await http.get(Uri.parse('$_apiUrl$prefix'));

      if (response.statusCode != 200) {
        throw Exception('API Error: ${response.statusCode}');
      }

      // 4. Search results for the suffix
      // API returns format: SUFFIX:COUNT\nSUFFIX:COUNT...
      final lines = response.body.split('\r\n');

      for (final line in lines) {
        final parts = line.split(':');
        if (parts.length != 2) continue;

        final suffix = parts[0];
        final count = int.tryParse(parts[1]) ?? 0;

        if (suffix == suffixToMatch) {
          return count; // Found match!
        }
      }

      return 0; // Safe (no match found)
    } catch (e) {
      // Fail safely
      return -1; // Error code
    }
  }
}
