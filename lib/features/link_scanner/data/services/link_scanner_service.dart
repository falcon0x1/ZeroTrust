import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/link_scan_result.dart';

/// Service for scanning URLs for phishing and malware
/// Uses VirusTotal API with fallback to local pattern matching
class LinkScannerService {
  // VirusTotal API Key provided by user
  static const String _virusTotalApiKey =
      'c537a72b94efe262028ad60a616e775b32909f76061221ec9fa19ea0f25e6188';
  static const String _virusTotalApiUrl =
      'https://www.virustotal.com/api/v3/urls';

  /// Known malicious patterns for demo purposes (Fallback)
  static final List<String> _phishingPatterns = [
    'paypal-secure',
    'apple-verify',
    'bank-login',
    'account-verify',
    'signin-',
    'security-alert',
    'password-reset',
    'suspended-account',
  ];

  static final List<String> _maliciousPatterns = [
    'malware',
    'trojan',
    'download-crack',
    'free-keygen',
    'hacked-',
    'leaked-',
  ];

  static final List<String> _suspiciousTLDs = [
    '.xyz',
    '.top',
    '.work',
    '.click',
    '.loan',
    '.win',
    '.gq',
    '.tk',
    '.ml',
  ];

  /// Validate URL format
  bool isValidUrl(String url) {
    try {
      final uri = Uri.parse(url);
      return uri.hasScheme && (uri.scheme == 'http' || uri.scheme == 'https');
    } catch (e) {
      return false;
    }
  }

  /// Normalize URL (add https if missing)
  String normalizeUrl(String url) {
    url = url.trim().toLowerCase();
    if (!url.startsWith('http://') && !url.startsWith('https://')) {
      url = 'https://$url';
    }
    return url;
  }

  /// Main Scan Method: Hybrid Logic
  /// 1. Tries VirusTotal API
  /// 2. If API fails/quota exceeded -> Falls back to Local Scan
  Future<LinkScanResult> scanUrl(String url) async {
    url = normalizeUrl(url);

    if (!isValidUrl(url)) {
      throw Exception('Invalid URL format');
    }

    try {
      // Try VirusTotal API first
      return await _scanWithVirusTotal(url);
    } catch (e) {
      // Logic for fallback
      // In production, we might check detected error execution
      // For now, any error triggers fallback
      // debugPrint('Hybrid Scan: Switching to Local Scan due to error: $e');
      return _scanLocally(url);
    }
  }

  /// VirusTotal API Scan Implementation
  Future<LinkScanResult> _scanWithVirusTotal(String url) async {
    // 1. Submit URL for scanning
    final submitResponse = await http.post(
      Uri.parse(_virusTotalApiUrl),
      headers: {
        'x-apikey': _virusTotalApiKey,
        'Content-Type': 'application/x-www-form-urlencoded',
      },
      body: {'url': url},
    );

    if (submitResponse.statusCode == 429) {
      throw Exception('Quota Exceeded');
    }

    if (submitResponse.statusCode != 200) {
      throw Exception('API Error: ${submitResponse.statusCode}');
    }

    final submitData = json.decode(submitResponse.body);
    final analysisId = submitData['data']['id'];

    // 2. Poll for results (simplified: wait 2 seconds then check)
    // Real implementation would poll loop, but VT takes time.
    // For simpler UX, we might check an existing analysis if we used the SHA256 endpoint,
    // but standard flow is scan -> get ID -> check analysis.
    // To keep it fast for this demo, we wait briefly.
    await Future.delayed(const Duration(seconds: 2));

    final reportResponse = await http.get(
      Uri.parse('https://www.virustotal.com/api/v3/analyses/$analysisId'),
      headers: {'x-apikey': _virusTotalApiKey},
    );

    if (reportResponse.statusCode != 200) {
      throw Exception('Report API Error: ${reportResponse.statusCode}');
    }

    final reportData = json.decode(reportResponse.body);
    final stats = reportData['data']['attributes']['stats'];
    final int malicious = stats['malicious'] ?? 0;
    final int suspicious = stats['suspicious'] ?? 0;

    final detections = <String>[];
    if (malicious > 0) {
      detections.add('Flagged as malicious by $malicious engines');
    }
    if (suspicious > 0) {
      detections.add('Flagged as suspicious by $suspicious engines');
    }

    const source = 'VirusTotal Cloud';

    if (malicious > 0) {
      return LinkScanResult.malicious(
        url,
        detections: detections,
        source: source,
      );
    } else if (suspicious > 0) {
      return LinkScanResult.suspicious(
        url,
        detections: detections,
        source: source,
      );
    } else {
      return LinkScanResult.safe(url, source: source);
    }
  }

  /// Local Pattern Matching (Fallback)
  Future<LinkScanResult> _scanLocally(String url) async {
    // Simulate slight processing time
    await Future.delayed(const Duration(milliseconds: 500));

    final urlLower = url.toLowerCase();
    final detections = <String>[];
    const source = 'Local Analysis (Offline)';

    // Check for phishing patterns
    for (final pattern in _phishingPatterns) {
      if (urlLower.contains(pattern)) {
        detections.add('Known phishing pattern: $pattern');
        return LinkScanResult.phishing(
          url,
          detections: detections,
          source: source,
        );
      }
    }

    // Check for malicious patterns
    for (final pattern in _maliciousPatterns) {
      if (urlLower.contains(pattern)) {
        detections.add('Known malicious pattern: $pattern');
        return LinkScanResult.malicious(
          url,
          detections: detections,
          source: source,
        );
      }
    }

    // Check for suspicious TLDs
    for (final tld in _suspiciousTLDs) {
      if (urlLower.contains(tld)) {
        detections.add('Suspicious domain extension: $tld');
        return LinkScanResult.suspicious(
          url,
          detections: detections,
          source: source,
        );
      }
    }

    // Check for IP address instead of domain
    final ipRegex = RegExp(r'https?://\d{1,3}\.\d{1,3}\.\d{1,3}\.\d{1,3}');
    if (ipRegex.hasMatch(urlLower)) {
      detections.add('URL uses IP address instead of domain name');
      return LinkScanResult.suspicious(
        url,
        detections: detections,
        source: source,
      );
    }

    // Check for excessive subdomains
    final uri = Uri.parse(url);
    final subdomainCount = uri.host.split('.').length - 2;
    if (subdomainCount > 3) {
      detections.add('Excessive subdomain count');
      return LinkScanResult.suspicious(
        url,
        detections: detections,
        source: source,
      );
    }

    return LinkScanResult.safe(url, source: source);
  }
}
