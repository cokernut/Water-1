package top.whisper.feiyu.util

import android.util.Log
import kotlinx.serialization.decodeFromString
import kotlinx.serialization.encodeToString
import kotlinx.serialization.json.Json
import okhttp3.*
import okio.ByteString
import top.whisper.feiyu.model.Message
import java.util.concurrent.TimeUnit

class SFUUtil private constructor() {
    companion object {
        val instance: SFUUtil by lazy(mode = LazyThreadSafetyMode.SYNCHRONIZED) {
            SFUUtil()
        }
    }

    var mWebSocket: WebSocket? = null

    fun connect(userId: String) {
        val url = "ws://192.168.31.150:9999/ws?userId=$userId"
        val mClient = OkHttpClient.Builder()
            .pingInterval(10, TimeUnit.SECONDS) //心跳间隔
            .readTimeout(60, TimeUnit.SECONDS) //设置读取超时时间
            .writeTimeout(60, TimeUnit.SECONDS) //设置写的超时时间
            .connectTimeout(60, TimeUnit.SECONDS) //设置连接超时时间
            .build()
        val request: Request = Request.Builder()
            .url(url)
            .build()
        Log.i("connect===", "3333")
        mWebSocket = mClient.newWebSocket(request, MyWebSocketListener())
    }

    fun disconnect() {
        mWebSocket?.let {
            mWebSocket!!.close(1000, null)
            mWebSocket = null
        }
    }

    fun send(code: Int, any: Any) {
        val message = Message(code, Json.encodeToString(any))
        send(Json.encodeToString(message))
    }

    fun send(string: String) {
        mWebSocket?.let {
            mWebSocket!!.send(string)
        }
    }

    fun send(string: ByteString) {
        mWebSocket?.let {
            mWebSocket!!.send(string)
        }
    }

    inner class MyWebSocketListener :WebSocketListener(){
        override fun onOpen(webSocket: WebSocket, response: Response) {
            println("WebSocketListener onOpen 连接到服务器 ")
        }


        override open fun onMessage(webSocket: WebSocket, text: String) {
            val message = Json.decodeFromString<Message>(text)
            ReceiveUtil.receive(message)
            println("WebSocketListener onMessage 收到消息 $text")
        }


        override open fun onMessage(webSocket: WebSocket, bytes: ByteString) {
            val message = Json.decodeFromString<Message>(bytes.toString())
            ReceiveUtil.receive(message)
            println("WebSocketListener onMessage  收到消息 bytes ")
        }


        override open fun onClosing(webSocket: WebSocket, code: Int, reason: String) {
            println("WebSocketListener onClosing ")
        }


        override open fun onClosed(webSocket: WebSocket, code: Int, reason: String) {
            println("WebSocketListener onClosed 关闭")
        }


        override open fun onFailure(webSocket: WebSocket, t: Throwable, response: Response?) {
            println("WebSocketListener onFailure 失败")
            //可以一段延时后再次调用mClient.newWebSocket 重连，见下一段
        }
    }
}
