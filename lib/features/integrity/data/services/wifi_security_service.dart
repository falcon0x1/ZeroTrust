import 'package:network_info_plus/network_info_plus.dart';

class WifiSecurityService {
  final NetworkInfo _networkInfo = NetworkInfo();

  Future<String?> getWifiName() async {
    try {
      return await _networkInfo.getWifiName(); // SSID
    } catch (e) {
      return 'Unknown';
    }
  }

  Future<String?> getWifiBSSID() async {
    try {
      return await _networkInfo.getWifiBSSID();
    } catch (e) {
      return null;
    }
  }

  Future<String?> getGatewayIp() async {
    try {
      return await _networkInfo.getWifiGatewayIP();
    } catch (e) {
      return null;
    }
  }

  Future<bool> isSuspiciousGateway() async {
    final gateway = await getGatewayIp();
    if (gateway == null) return false;

    // Standard gateways usually end in .1 or .254
    // This is a naive heuristic but useful for basic warnings
    // Specific ARP spoofing detection requires lower level access (C++)

    // For this demo/app level, we check if we are on a public subnet that is uncommon
    // Or if the gateway is missing.
    return false; // difficult to determine purely by IP without ARP table
  }

  // Without lower level access, we can't reliably get encryption type on standard Android APIs easily
  // We will infer risk from SSID names (e.g. "Guest", "Free")
  bool isRiskySSID(String? ssid) {
    if (ssid == null) return false;
    final lower = ssid.toLowerCase().replaceAll('"', '');
    return lower.contains('free') ||
        lower.contains('guest') ||
        lower.contains('public') ||
        lower.contains('starbucks') ||
        lower.contains('airport');
  }
}
