package top.whisper.water;

import android.content.Context;
import android.util.Log;

import androidx.annotation.NonNull;
import androidx.annotation.Nullable;

import top.whisper.water.utils.NativeMethod;

import java.io.File;
import java.lang.reflect.Field;

import io.flutter.embedding.engine.loader.FlutterApplicationInfo;
import io.flutter.embedding.engine.loader.FlutterLoader;

public class PSCFlutterLoader extends FlutterLoader {
    private static final String TAG = "PSCFlutterLoader";

    private static final PSCFlutterLoader flutterLoaderInstance = new PSCFlutterLoader();
    public static PSCFlutterLoader getInstance() {
        return flutterLoaderInstance;
    }

    private boolean initFlag = false;

    @Override
    public void ensureInitializationComplete(@NonNull Context applicationContext, @Nullable String[] args) {
        Log.i("Hotfix====","Hotfix===ensureInitializationComplete");
        File file = new File(applicationContext.getFilesDir(), NativeMethod.INSTANCE.getVersionCode() + "/libapp.so");
        Log.i("Hotfix====","Hotfix======" + file.getAbsolutePath());
        if(file.exists()) {
            String name = file.getAbsolutePath();
            Log.i("Hotfix====","Hotfix===file.exists===" + name);
            FlutterApplicationInfo flutterApplicationInfo = top.whisper.water.PSCApplicationInfoLoader.load(applicationContext, name);
            try {
                Log.i("Hotfix====","Hotfix======" + flutterApplicationInfo.nativeLibraryDir);
                Class FlutterLoaderClass = Class.forName("io.flutter.embedding.engine.loader.FlutterLoader");
                Field nameField = FlutterLoaderClass.getDeclaredField("flutterApplicationInfo");
                nameField.setAccessible(true);
                nameField.set(this, flutterApplicationInfo);

                Field initialized = FlutterLoaderClass.getDeclaredField("initialized");
                initialized.setAccessible(true);
                initialized.set(this, initFlag);
                initFlag = true;
            } catch (Exception e) {
                Log.i("Hotfix====",e.toString());
                e.printStackTrace();
            }
        }
        super.ensureInitializationComplete(applicationContext, args);
    }
}
