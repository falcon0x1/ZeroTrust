import 'package:flutter/foundation.dart';
import 'package:safe_device/safe_device.dart';
import 'package:local_auth/local_auth.dart';

class DeviceIntegrityService {
  final LocalAuthentication _localAuth = LocalAuthentication();

  Future<bool> isJailbroken() async {
    try {
      if (kDebugMode) return false; // Avoid false positives in dev
      return await SafeDevice.isJailBroken;
    } catch (e) {
      return false;
    }
  }

  Future<bool> isRealDevice() async {
    try {
      return await SafeDevice.isRealDevice;
    } catch (e) {
      return true; // Assume real if check fails
    }
  }

  Future<bool> isDevModeEnabled() async {
    try {
      return await SafeDevice.isDevelopmentModeEnable;
    } catch (e) {
      return false;
    }
  }

  Future<bool> isSecureLockScreen() async {
    try {
      return await _localAuth.isDeviceSupported();
    } catch (e) {
      return false;
    }
  }

  Future<Map<String, dynamic>> getFullIntegrityReport() async {
    return {
      'isJailbroken': await isJailbroken(),
      'isRealDevice': await isRealDevice(),
      'isDevMode': await isDevModeEnabled(),
      'hasSecureLock': await isSecureLockScreen(),
    };
  }
}
