import 'package:permission_handler/permission_handler.dart';

import '../page/common/single_alert_dialog.dart';
import 'local_storage.dart';

class PermissionUtil {
  //录音权限
  static void requestMicroPermissions({Function? back}) async{
    Map<Permission, PermissionStatus> statuses = await [Permission.microphone].request();
    bool isOk = true;
    for (var status in statuses.keys) {
      if( statuses[status]==PermissionStatus.permanentlyDenied||statuses[status]==PermissionStatus.denied){
        isOk = false;
      }
    }
    if(back!=null){
      back(isOk);
    }
  }
  //判断相机和录音权限并申请
  static void requestCameraAndMicroPermissions({Function? back}) async{
    Map<Permission, PermissionStatus> statuses  = await [Permission.camera, Permission.microphone].request();
    bool isOk = true;
    for (var status in statuses.keys) {
      if(statuses[status]==PermissionStatus.permanentlyDenied ||statuses[status]==PermissionStatus.denied){
        isOk = false;
      }
    }
    if(back!=null){
      back(isOk);
    }
  }

  //判断相机权限并申请
  static void requestCameraPermissions({Function? back}) async{
    Map<Permission, PermissionStatus> statuses = await [Permission.camera].request();
    bool isOk = true;
    for (var status in statuses.keys) {
      if(statuses[status]==PermissionStatus.permanentlyDenied ||statuses[status]==PermissionStatus.denied){
        isOk = false;
      }
    }
    if(back!=null){
      back(isOk);
    }
  }

  //存储权限
  static void requestStoragePermissions({Function? back}) async{
    Map<Permission, PermissionStatus> statuses = await [Permission.storage].request();
    bool isOk = true;
    for (var status in statuses.keys) {
      if(statuses[status]==PermissionStatus.permanentlyDenied ||statuses[status]==PermissionStatus.denied){
        isOk = false;
      }
    }
    if(back!=null){
      back(isOk);
    }
  }
  //存储权限
  static Future<bool> StoragePermissions() async{
    Map<Permission, PermissionStatus> statuses = await [Permission.storage].request();
    bool isOk = true;
    for (var status in statuses.keys) {
      if(statuses[status]==PermissionStatus.permanentlyDenied ||statuses[status]==PermissionStatus.denied){
        isOk = false;
      }
    }
    return isOk;
  }


  //存储权限
  static void requestPhotosPermissions({Function? back}) async{
    Map<Permission, PermissionStatus> statuses = await [Permission.photos].request();
    bool isOk = true;
    for (var status in statuses.keys) {
      if(statuses[status]==PermissionStatus.permanentlyDenied ||statuses[status]==PermissionStatus.denied){
        isOk = false;
      }
    }
    if(back!=null){
      back(isOk);
    }
  }

  //通知权限
  static void requestNoticePermissions({Function? back}) async{
    Map<Permission, PermissionStatus> statuses = await [Permission.notification].request();
    bool isOk = true;
    for (var status in statuses.keys) {
      if(statuses[status]==PermissionStatus.permanentlyDenied ||statuses[status]==PermissionStatus.denied){
        isOk = false;
      }
    }
    if(back!=null){
      back(isOk);
    }
  }
  //通知权限
  static void checkNoticePermissions({Function? back}) async{
    bool isOk = true;
    var status = await Permission.notification.status;
    if (status.isDenied) {
      isOk = false;
    }
    if(back!=null){
      back(isOk);
    }
  }

  //位置权限
  static void requestLocationPermissions({Function? back}) async{
    bool result = false;
    int count = LocalStorage().getUserInt("localRequestLocationPermissions", defaultValue : 100);
    if (count > 3) {
      SingleAlertDialog().show(SingleAlertType.basis, "温馨提示", "应用将获取您的位置权限", ()async{
        Map<Permission, PermissionStatus> statuses = await [Permission.location].request();
        bool isOk = true;
        for (var status in statuses.keys) {
          if (statuses[status] == PermissionStatus.permanentlyDenied || statuses[status] == PermissionStatus.denied) {
            isOk = false;
            LocalStorage().saveUserInt("localRequestLocationPermissions", 1);
          }
        }
        result = result || isOk;
      }, cancel: () {
        LocalStorage().saveUserInt("localRequestLocationPermissions", 1);
      });
    } else {
      LocalStorage().saveUserInt("localRequestLocationPermissions", ++count);
    }
    if(back!=null){
      back(result);
    }
  }

  //位置权限
  static Future<bool> checkLocationPermissions() async{
    var status  = await Permission.location.status;
    bool isOk = true;
    if (status.isDenied || status.isPermanentlyDenied) {
        isOk = false;
    }
    return isOk;
  }
}