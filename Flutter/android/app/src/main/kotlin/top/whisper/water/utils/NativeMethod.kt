package top.whisper.water.utils

import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.location.Address
import android.location.Geocoder
import android.location.LocationManager
import android.net.Uri
import android.os.Build
import android.util.Log
import androidx.core.app.ActivityCompat
import androidx.core.app.NotificationCompat
import androidx.core.content.FileProvider
import com.blankj.utilcode.util.FileUtils
import com.blankj.utilcode.util.RomUtils
import me.leolin.shortcutbadger.ShortcutBadger
import java.io.File
import java.io.IOException
import android.Manifest
import io.flutter.plugin.common.MethodChannel
import top.whisper.water.*
import com.blankj.utilcode.util.DeviceUtils

object NativeMethod {
    fun getAndroidId(): String{
        return DeviceUtils.getAndroidID()
    }

    fun getPlatformType(): String{
        return BuildConfig.PlatformType
    }

    fun getChannelId(context: Context): String{
        return BuildConfig.ChannelId
    }

    fun getVersionCode(): Int{
        return BuildConfig.VERSION_CODE
    }

    fun getVersionName(): String{
        return BuildConfig.VERSION_NAME
    }

    fun getPackageName(): String{
        return BuildConfig.APPLICATION_ID
    }


    fun getABI(): String {
        var abi = "armeabi-v7a"
        if (Build.SUPPORTED_64_BIT_ABIS.isNotEmpty()) {
            abi = "arm64-v8a"
        }
        return abi
    }


    // 发送通知
    fun setNotification(context: Context, title: String, text: String, id: Int, count: Int) {
        val channelId = getPackageName()
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O) {

        } else {
            val importance = NotificationManager.IMPORTANCE_HIGH
            val mChannel = NotificationChannel(channelId, "消息通知", importance).apply {
                description = "消息通知"
                setShowBadge(true)
            }
            val notificationManager = context.getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager
            notificationManager.createNotificationChannel(mChannel)

            if (count > 0) {
                val intent = Intent(context, MainActivity::class.java)
                val pi = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
                    PendingIntent.getActivity(context, 0, intent, PendingIntent.FLAG_IMMUTABLE)
                } else {
                    PendingIntent.getActivity(context, 0, intent, 0)
                }
                val notification = NotificationCompat.Builder(context, channelId)
                    .setContentTitle(title)
                    .setContentText(text)
                    .setAutoCancel(true)
                    .setWhen(System.currentTimeMillis())
                    .setContentIntent(pi)
                    .setSmallIcon(R.mipmap.ic_launcher)
                    .setNumber(count)
                    .build()

                notificationManager.notify(id, notification)
            } else {
                notificationManager.cancel(id)
            }
        }
    }

    // 显示消息红点
    fun showBadge(context: Context, title: String, text: String, id: Int, count: Int) {
        Log.d("badge======", "showBadge=====$count")

        val channelId = getPackageName()
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O || RomUtils.isHuawei()  || RomUtils.isVivo()) {
            ShortcutBadger.applyCount(context, count)
        } else {
            val importance = NotificationManager.IMPORTANCE_DEFAULT
            val mChannel = NotificationChannel(channelId, "消息通知", importance).apply {
                description = "消息通知"
                setShowBadge(true)
            }
            val notificationManager = context.getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager
            notificationManager.createNotificationChannel(mChannel)

            if (count > 0) {
                val intent = Intent(context, MainActivity::class.java)
                val pi = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
                    PendingIntent.getActivity(context, 0, intent, PendingIntent.FLAG_IMMUTABLE)
                } else {
                    PendingIntent.getActivity(context, 0, intent, 0)
                }
                val notification = NotificationCompat.Builder(context, channelId)
                    .setContentTitle(title)
                    .setContentText(text)
                    .setAutoCancel(true)
                    .setWhen(System.currentTimeMillis())
                    .setContentIntent(pi)
                    .setSmallIcon(R.mipmap.ic_launcher)
                    .setNumber(count)
                    .build()

                notificationManager.notify(id, notification)
            } else {
                notificationManager.cancel(id)
            }
        }
    }

    fun installApk(apkPath: String) {
        //获取下载文件的Uri
        if (FileUtils.isFileExists(apkPath)) {
            val intent = Intent(Intent.ACTION_VIEW)
            val uri = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.N) {
                intent.addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION)
                FileProvider.getUriForFile(App.app, App.app.packageName + ".provider", File(apkPath))
            } else {
                Uri.fromFile(File(apkPath))
            }
            intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
            intent.setDataAndType(uri,"application/vnd.android.package-archive")
            App.app.startActivity(intent)
        }
    }

    fun getFileMD5(path: String): String {
        return FileUtils.getFileMD5ToString(path)
    }

    fun getLocation(context: Context, channel: MethodChannel) {
        var city = ""
        var province = ""
        var district = ""
        var info = ""
        val locationManager = context.getSystemService(Context.LOCATION_SERVICE) as LocationManager

        if (ActivityCompat.checkSelfPermission(
                context,
                Manifest.permission.ACCESS_FINE_LOCATION
            ) != PackageManager.PERMISSION_GRANTED &&
            ActivityCompat.checkSelfPermission(
                context,
                Manifest.permission.ACCESS_COARSE_LOCATION
            ) != PackageManager.PERMISSION_GRANTED
        ) {
            Log.i("location", "location=====无定位权限")
            info = ""
        }

        val location = locationManager.getLastKnownLocation(LocationManager.NETWORK_PROVIDER)

        if (location != null) {
            val geocoder = Geocoder(context)
            try {
                val address: List<Address>? = geocoder.getFromLocation(location.latitude, location.longitude, 1)
                if (address != null && address.isNotEmpty()) {
                    city = address[0].locality
                    province = address[0].adminArea
                    district = address[0].subLocality
                }
                info = "$province-$city-$district"
            } catch (e: IOException) {
                e.printStackTrace()
            }
        }
        channel.invokeMethod(Config.flutter_method_locationResult, mapOf(Config.argument_locationResult to info));
    }
}