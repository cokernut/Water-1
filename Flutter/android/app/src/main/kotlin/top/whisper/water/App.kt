package top.whisper.water

import android.content.Context
import androidx.multidex.MultiDex
import io.flutter.app.FlutterApplication


class App : FlutterApplication() {
    companion object{
        lateinit  var  app : App
    }

    override fun attachBaseContext(base: Context?) {
        super.attachBaseContext(base)
        MultiDex.install(this)
    }

    override fun onCreate() {
//        if (Looper.myLooper() == Looper.getMainLooper()) {
//            Log.i("App===", "App====mainThread===hotfix")
//            val flutterInjector = FlutterInjector.instance()
//            try {
//                val flutterInjectorClass = Class.forName("io.flutter.FlutterInjector")
//                val nameField: Field = flutterInjectorClass.getDeclaredField("flutterLoader")
//                nameField.isAccessible = true
//                nameField.set(flutterInjector, PSCFlutterLoader.getInstance())
//            } catch (e: java.lang.Exception) {
//                e.printStackTrace()
//            }
//        }
        super.onCreate()
    }
}