import 'package:flutter/services.dart';

class DevicePolicy {

  static const platform =
      MethodChannel('emi_locker/device_policy');

  static Future enableKiosk() async {
    await platform.invokeMethod("enableKiosk");
  }

  static Future blockUninstall() async {
    await platform.invokeMethod("blockUninstall");
  }
}