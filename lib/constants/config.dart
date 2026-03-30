
import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:dart_ipify/dart_ipify.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/services.dart';
import 'package:get_ip_address/get_ip_address.dart';
import 'package:kitser_app/constants/helper.dart';
import 'package:network_info_plus/network_info_plus.dart';
import 'package:permission_handler/permission_handler.dart';

class Config{
  Map<String, dynamic> parseJwt(String token) {
    log("String token::" + token.toString());

    final parts = token.split('.');
    if (parts.length != 3) {
      throw Exception('invalid token');
    }

    final payload = decodeBase64(parts[1]);
    // log("payload"+payload.toString());
    final payloadMap = json.decode(payload);
    log("payloadMap" + payloadMap.toString());
    if (payloadMap is! Map<String, dynamic>) {
      throw Exception('invalid payload');
    }

    return payloadMap;
  }
  static Future<String?> getdeviceModel() async {
    var deviceInfo = DeviceInfoPlugin();
    if (Platform.isIOS) {
      // import 'dart:io'

      var iosDeviceInfo = await deviceInfo.iosInfo;
      return iosDeviceInfo.model; // unique ID on iOS
    } else if (Platform.isAndroid) {
      var androidDeviceInfo = await deviceInfo.androidInfo;
      return androidDeviceInfo.model; // unique ID on Android
    }
    return null;
  }

  static Future<String?> getdeviceBrand() async {
    var deviceInfo = DeviceInfoPlugin();
    if (Platform.isIOS) {
      // import 'dart:io'

      var iosDeviceInfo = await deviceInfo.iosInfo;
      return iosDeviceInfo.name; // unique ID on iOS
    } else if (Platform.isAndroid) {
      var androidDeviceInfo = await deviceInfo.androidInfo;
      return androidDeviceInfo.brand; // unique ID on Android
    }
    return null;
  }
  static Future<String?> getdeviceId() async {
    var deviceInfo = DeviceInfoPlugin();
    if (Platform.isIOS) {
      // import 'dart:io'

      var iosDeviceInfo = await deviceInfo.iosInfo;
      return iosDeviceInfo.identifierForVendor; // unique ID on iOS
    } else if (Platform.isAndroid) {
      var androidDeviceInfo = await deviceInfo.androidInfo;
      return androidDeviceInfo.id; // unique ID on Android
    }
    return null;
  }
   Future<List<String>> setNetwork() async {
    final info = NetworkInfo();

    List<String>? wifiinfo = ["", ""];
    var locationStatus = await Permission.location.status;
    if (locationStatus.isDenied) {
      // await Permission.locationWhenInUse.request();
      if (Platform.isAndroid) {
        await Permission.location.request();
      }
      //await Permission.locationAlways.request();
    }
    if (locationStatus.isGranted) {
      print("network2");
      // await Permission.locationWhenInUse.request();
      await HelperFunctions.saveLocationSharedPref('true');
      //await Permission.locationAlways.request();
    }

    if (await Permission.location.isRestricted) {
      // openAppSettings();
    }
    if (locationStatus.isPermanentlyDenied) {
      // openAppSettings();
    }

    wifiinfo[0] =
        await info.getWifiName() == null ? '' : (await info.getWifiName())!;
    wifiinfo[1] =
        await info.getWifiIP() == null ? '0' : (await info.getWifiIP())!;
    // var wifiName = await info.getWifiIP();
    log('wifiName $wifiinfo');

    return wifiinfo;
  }
   Future<List<String>> getIosNetworkInfo() async {
    const platform = MethodChannel('your_channel_name');
    List<String>? NetworkinfoIos = ["", ""];

    try {
      var ipAddress = IpAddress(type: RequestType.text);
      String? data = await ipAddress.getIpAddress();
      //
      final result = await platform.invokeMethod('getSwiftVariable');
      NetworkinfoIos[0] = result?.toString() ?? 'Local Network' ;
      NetworkinfoIos[1] = data?.toString()?? '00.00.0.00' ;
      // NetworkinfoIos[0] = result == null ? 'Local Network' : result.toString();
      // NetworkinfoIos[1] = data == null ? '00.00.0.00' : data.toString();
      // print('Swift variable: ${NetworkinfoIos[0]} - ${NetworkinfoIos[1]}');

      return NetworkinfoIos;
    } on PlatformException catch (e) {
      var ipAddress = IpAddress(type: RequestType.text);
      String? data = await ipAddress.getIpAddress();
      //
      NetworkinfoIos[0] = 'Local Network';
        NetworkinfoIos[1] = data?.toString()  ?? '00.00.0.00';
      // NetworkinfoIos[1] = data == null ? '00.00.0.00' : data.toString();
      print('Failed to get Swift variable: ${e.message}');
      return NetworkinfoIos;
    }
  }
 static Future<String> getipaddress() async {
    final ipv4 = await Ipify.ipv4();
    print("ipv4" + ipv4); 

    final ipv6 = await Ipify.ipv64();
    print("ipv6" + ipv6); 

    final ipv4json = await Ipify.ipv64(format: Format.JSON);
    print(ipv4json);
    return ipv4;
  }
  String decodeBase64(String str) {
    //'-', '+' 62nd char of encoding,  '_', '/' 63rd char of encoding
    String output = str.replaceAll('-', '+').replaceAll('_', '/');
    switch (output.length % 4) {
      // Pad with trailing '='
      case 0: // No pad chars in this case
        break;
      case 2: // Two pad chars
        output += '==';
        break;
      case 3: // One pad char
        output += '=';
        break;
      default:
        throw Exception('Illegal base64url string!"');
    }

    return utf8.decode(base64Url.decode(output));
  }
}