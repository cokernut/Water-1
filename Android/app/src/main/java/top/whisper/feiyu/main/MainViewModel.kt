package top.whisper.feiyu.main

import android.util.Log
import androidx.lifecycle.ViewModel
import top.whisper.feiyu.util.WSUtil

class MainViewModel : ViewModel() {

    private var userId: String = ""

    fun setUserId(newUserId: String?) {
        if (newUserId != null) {
            userId = newUserId
        }
    }

    fun connect() {
        Log.i("connect===", "1111")
        if (userId.isNotEmpty()) {
            Log.i("connect===", userId)
            WSUtil.instance.connect(userId)
        }
    }

    fun disconnect() {
        WSUtil.instance.disconnect()
    }
}