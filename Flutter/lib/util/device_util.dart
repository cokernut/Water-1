import 'package:device_info_plus/device_info_plus.dart';

import 'log_util.dart';

class DeviceUtils {
  static final DeviceUtils _instance = DeviceUtils._internal();
  factory DeviceUtils() => _instance;
  DeviceUtils._internal(){
    init();
  }

  init() {
    deviceInfoPlugin = DeviceInfoPlugin();
    deviceInfoPlugin.deviceInfo.then((value) => {
      LogUtil.d("Device======Info：${value.data}"),
      _info = value.data
    });
  }

  late DeviceInfoPlugin deviceInfoPlugin;
  /// Info：{id: RKQ1.200826.002, host: m1-xm-ota-bd126.bj.idc.xiaomi.com, tags: release-keys, type: user, model: Mi 10,
  /// board: umi, brand: Xiaomi, device: umi, product: umi_global, display: RKQ1.200826.002 test-keys, hardware: qcom,
  /// androidId: 83cbfdda8b70281f, bootloader: unknown,
  /// version: {baseOS: , sdkInt: 30, release: 11, codename: REL, incremental: V12.5.4.0.RJBMIXM, previewSdkInt: 0, securityPatch: 2022-01-01},
  /// fingerprint: Xiaomi/umi_global/umi:11/RKQ1.200826.002/V12.5.4.0.RJBMIXM:user/release-keys, manufacturer: Xiaomi, supportedAbis: [arm64-v8a, armeabi-v7a, armeabi],
  /// systemFeatures: [android.hardware.sensor.proximity, android.hardware.sensor.accelerometer, android.software.controls, android.hardware.faketouch, android.hardware.usb.accessory, android.hardware.telephony.cdma,
  late Map<String, dynamic> _info;

  Map<String, dynamic> get deviceInfo => _info;
  //
  // String getAndroidId() {
  //   return _info!["androidId"];
  // }
}
