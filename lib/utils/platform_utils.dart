import 'dart:io';
import 'package:flutter/services.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';

class PlatformUtils {
  static const platform = MethodChannel('com.example.flip/gc');

  static Future<void> triggerGarbageCollection() async {
    if (Platform.isAndroid) {
      try {
        await platform.invokeMethod('triggerGC');
      } catch (e) {
        // Handle silently
      }
    }
  }

  static Future<bool> isHighEndDevice() async {
    try {
      final size = WidgetsBinding.instance.window.physicalSize;
      final pixelRatio = WidgetsBinding.instance.window.devicePixelRatio;
      final resolution = size.width * pixelRatio * size.height * pixelRatio;
      return resolution >=
          1920 * 1080 * pixelRatio * pixelRatio; // 1080p or higher
    } catch (e) {
      return false;
    }
  }

  static Future<bool> isFastNetwork() async {
    try {
      final connectivityResult = await Connectivity().checkConnectivity();
      return connectivityResult == ConnectivityResult.wifi ||
          connectivityResult == ConnectivityResult.mobile;
    } catch (e) {
      return false;
    }
  }
}
