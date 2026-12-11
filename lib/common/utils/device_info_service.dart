import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/foundation.dart';

class DeviceInfoService {
  final DeviceInfoPlugin _plugin;
  Map<String, String>? _cachedDeviceInfo;

  DeviceInfoService({DeviceInfoPlugin? plugin})
      : _plugin = plugin ?? DeviceInfoPlugin();

  /// Returns:
  /// {
  ///   "deviceId": "...",
  ///   "platform": "android",
  ///   "ipAddress": "192.168.1.10"
  /// }
  Future<Map<String, String>> getDeviceInfo() async {
    if (_cachedDeviceInfo != null) return _cachedDeviceInfo!;

    final platform = kIsWeb ? 'web' : Platform.operatingSystem;
    final deviceId = await _resolveDeviceId();
    final ipAddress = await _resolveLocalIp();

    _cachedDeviceInfo = {
      'deviceId': deviceId,
      'platform': platform,
      'ipAddress': ipAddress,
    };
    return _cachedDeviceInfo!;
  }

  Future<String> _resolveDeviceId() async {
    try {
      if (kIsWeb) {
        final web = await _plugin.webBrowserInfo;
        return web.userAgent ?? 'web-browser';
      }
      if (Platform.isAndroid) {
        final android = await _plugin.androidInfo;
        return '${android.brand}-${android.model}-${android.id}';
      }
      if (Platform.isIOS) {
        final ios = await _plugin.iosInfo;
        return ios.identifierForVendor ?? ios.utsname.machine;
      }
    } catch (_) {
      // Fallback if running on desktop/emulator without platform support
    }
    return 'flutter-${kIsWeb ? 'web' : Platform.operatingSystem}';
  }

  Future<String> _resolveLocalIp() async {
    if (kIsWeb) return 'unknown';
    try {
      final interfaces = await NetworkInterface.list(
        type: InternetAddressType.IPv4,
      );
      for (final interface in interfaces) {
        for (final addr in interface.addresses) {
          if (!addr.isLoopback) return addr.address;
        }
      }
    } catch (_) {
      // Ignore if network interfaces cannot be read
    }
    return 'unknown';
  }
}