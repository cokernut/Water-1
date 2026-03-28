package top.whisper.water

object Config {
    //是否显示隐私提示，默认显示（true）, false表示用户已经同意隐私协议
    const val native_method_getAndroidId = "native_method_getAndroidId"
    const val native_method_getChannelId = "native_method_getChannelId"
    const val native_method_getPlatformType = "native_method_getPlatformType"
    const val native_method_getVersionCode = "native_method_getVersionCode"
    const val native_method_getVersionName = "native_method_getVersionName"
    const val native_method_getPackageName = "native_method_getPackageName"
    const val native_method_installApk = "native_method_installApk"
    const val native_method_getOAID = "native_method_getOAID"
    const val native_method_showBadge = "native_method_showBadge"
    const val native_method_setNotification = "native_method_setNotification"
    const val native_method_getABI = "native_method_getABI"  //获取设备cpu架构
    const val native_method_getFileMD5 = "native_method_getFileMD5"  //获取文件MD5
    const val native_method_getLocation = "native_method_getLocation" //获取位置
    const val native_method_getDeviceLevel = "native_method_getDeviceLevel"
    const val native_method_setLockPatternEnabled = "native_method_setLockPatternEnabled"  //设置是否息屏
    const val native_method_startActivity = "native_method_startActivity"


    const val argument_apk_path = "argument_apk_path"
    const val argument_OAIDResult = "argument_OAIDResult"
    const val argument_badge_title = "argument_badge_title"
    const val argument_badge_text = "argument_badge_text"
    const val argument_badge_id = "argument_badge_id"
    const val argument_badge_count = "argument_badge_count"
    const val argument_notification_title = "argument_notification_title"
    const val argument_notification_text = "argument_notification_text"
    const val argument_notification_id = "argument_notification_id"
    const val argument_notification_count = "argument_notification_count"
    const val argument_locationResult = "argument_locationResult"

    const val flutter_method_OAIDResult = "flutter_method_OAIDResult"
    const val flutter_method_locationResult = "flutter_method_locationResult"
}