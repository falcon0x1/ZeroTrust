/// Model for link scan results
class LinkScanResult {
  final String url;
  final bool isSafe;
  final bool isPhishing;
  final bool isMalicious;
  final String status;
  final String statusDescription;
  final DateTime scanDate;
  final List<String> detections;
  final String scanSource; // New field

  LinkScanResult({
    required this.url,
    required this.isSafe,
    this.isPhishing = false,
    this.isMalicious = false,
    required this.status,
    required this.statusDescription,
    required this.scanDate,
    this.detections = const [],
    this.scanSource = 'Local Analysis',
  });

  /// Create a safe result
  factory LinkScanResult.safe(String url, {String source = 'Local Analysis'}) {
    return LinkScanResult(
      url: url,
      isSafe: true,
      isPhishing: false,
      isMalicious: false,
      status: 'Safe',
      statusDescription: 'No threats detected. This URL appears to be safe.',
      scanDate: DateTime.now(),
      scanSource: source,
    );
  }

  /// Create a phishing result
  factory LinkScanResult.phishing(
    String url, {
    List<String>? detections,
    String source = 'Local Analysis',
  }) {
    return LinkScanResult(
      url: url,
      isSafe: false,
      isPhishing: true,
      isMalicious: false,
      status: 'Phishing',
      statusDescription:
          'Warning! This URL has been identified as a phishing attempt. Do NOT enter any personal information.',
      scanDate: DateTime.now(),
      detections: detections ?? ['Phishing attempt detected'],
      scanSource: source,
    );
  }

  /// Create a malicious result
  factory LinkScanResult.malicious(
    String url, {
    List<String>? detections,
    String source = 'Local Analysis',
  }) {
    return LinkScanResult(
      url: url,
      isSafe: false,
      isPhishing: false,
      isMalicious: true,
      status: 'Malicious',
      statusDescription:
          'DANGER! This URL contains malware or other malicious content. Do NOT visit this site.',
      scanDate: DateTime.now(),
      detections: detections ?? ['Malware detected'],
      scanSource: source,
    );
  }

  /// Create a suspicious result
  factory LinkScanResult.suspicious(
    String url, {
    List<String>? detections,
    String source = 'Local Analysis',
  }) {
    return LinkScanResult(
      url: url,
      isSafe: false,
      isPhishing: false,
      isMalicious: false,
      status: 'Suspicious',
      statusDescription:
          'This URL shows suspicious characteristics. Proceed with caution.',
      scanDate: DateTime.now(),
      detections: detections ?? ['Suspicious behavior'],
      scanSource: source,
    );
  }
}
