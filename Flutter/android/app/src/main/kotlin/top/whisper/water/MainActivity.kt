package top.whisper.water

import android.content.Intent
import android.os.Bundle
import android.util.Log
import android.view.WindowManager
import com.github.gzuliyujiang.oaid.DeviceID
import com.github.gzuliyujiang.oaid.IGetter
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import top.whisper.water.utils.DeviceUtils
import top.whisper.water.utils.NativeMethod


class MainActivity : FlutterActivity(), MethodChannel.MethodCallHandler {
    private lateinit var channel: MethodChannel

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        channel = MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "top.whisper.water")
        channel.setMethodCallHandler(this)
    }

    override fun cleanUpFlutterEngine(flutterEngine: FlutterEngine) {
        super.cleanUpFlutterEngine(flutterEngine)
    }

    override fun onMethodCall(call: MethodCall, result: MethodChannel.Result) {
        when (call.method) {
            Config.native_method_getAndroidId -> {
                result.success(NativeMethod.getAndroidId())
            }
            Config.native_method_getPlatformType -> {
                result.success(NativeMethod.getPlatformType())
            }
            Config.native_method_getChannelId -> {
                result.success(NativeMethod.getChannelId(this))
            }
            Config.native_method_getVersionCode -> {
                result.success(NativeMethod.getVersionCode())
            }
            Config.native_method_getVersionName -> {
                result.success(NativeMethod.getVersionName())
            }
            Config.native_method_getPackageName -> {
                result.success(NativeMethod.getPackageName())
            }
            Config.native_method_getABI -> {
                result.success(NativeMethod.getABI())
            }
            Config.native_method_getLocation -> {
                NativeMethod.getLocation(this, channel)
            }
            Config.native_method_getFileMD5 -> {
                call.argument<String>("path")?.let {
                    result.success(NativeMethod.getFileMD5(it))
                }
            }
            Config.native_method_installApk -> {
                call.argument<String>(Config.argument_apk_path)?.let {
                    NativeMethod.installApk(it)
                }
            }
            Config.native_method_startActivity -> {
                val intent = Intent(context, MainActivity::class.java)
                startActivity(intent)
            }
            Config.native_method_getDeviceLevel -> {
                result.success(DeviceUtils.judgeDeviceLevel(this))
            }
            Config.native_method_getOAID -> {
                //result.success(DeviceIdentifier.getOAID(this))
                DeviceID.getOAID(this, object : IGetter {
                    override fun onOAIDGetComplete(result: String) {
                        // 不同厂商的OAID/AAID格式是不一样的，可进行MD5、SHA1之类的哈希运算统一
                        Log.i("OAID:", result)
                        channel.invokeMethod(
                            Config.flutter_method_OAIDResult,
                            mapOf(Config.argument_OAIDResult to result)
                        )
                    }

                    override fun onOAIDGetError(error: Exception) {
                        // 获取OAID/AAID失败
                        Log.i("OAID:", "获取OAID/AAID失败")
                        channel.invokeMethod(
                            Config.flutter_method_OAIDResult,
                            mapOf(Config.argument_OAIDResult to "")
                        )
                    }
                })
            }
            Config.native_method_showBadge -> {
                call.argument<String>(Config.argument_badge_title)?.let { title ->
                    call.argument<String>(Config.argument_badge_text)?.let { text ->
                        call.argument<Int>(Config.argument_badge_id)?.let { id ->
                            call.argument<Int>(Config.argument_badge_count)?.let {
                                //NativeMethod.showBadge(this, id, it)
                                NativeMethod.showBadge(this, title, text, id, it)
                            }
                        }
                    }
                }
//                call.argument<Int>(Config.argument_badge_count)?.let {
//                    NativeMethod.showBadge(this, it)
//                }
            }
            Config.native_method_setNotification -> {
                call.argument<String>(Config.argument_notification_title)?.let { title ->
                    call.argument<String>(Config.argument_notification_text)?.let { text ->
                        call.argument<Int>(Config.argument_notification_id)?.let { id ->
                            call.argument<Int>(Config.argument_notification_count)?.let {
                                NativeMethod.setNotification(this, title, text, id, it)
                            }
                        }
                    }
                }
            }
            Config.native_method_setLockPatternEnabled -> {
                call.argument<Boolean>("enabled")?.let {enabled ->
                    if(enabled) {
                        window.clearFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON)
                    } else {
                        window.addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON)
                    }
                }
            }
        }
    }

}