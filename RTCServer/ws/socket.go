package ws

import (
	"net/http"

	"lin.rtc/jwt"
	"lin.rtc/msfu"
	"lin.rtc/pkg/sfu"

	"github.com/gin-gonic/gin"
	"github.com/gorilla/websocket"
	"go.uber.org/zap"
)

var ClientMap map[string]*Client = make(map[string]*Client, 0)

var upgrader = websocket.Upgrader{
	ReadBufferSize:  4096,
	WriteBufferSize: 4096,
	CheckOrigin: func(r *http.Request) bool {
		return true
	},
}

func WS(c *gin.Context) {
	// token := c.Request.Header.Get("auth-token")
	token := c.Param("token")
	zap.L().Info("websocket开始连接:" + token)
	// userId := c.DefaultQuery("userId", "")
	// log.Println("websocket连接:", userId)
	claims, err := jwt.ParseToken(token)

	if err != nil {
		zap.L().Error("websocket连接错误:token解析失败")
		return
	}

	conn, err := upgrader.Upgrade(c.Writer, c.Request, nil)
	if err != nil {
		zap.L().Error("websocket连接错误:WebSocket升级失败")
		return
	}

	wsClient := &Client{
		Conn:       conn,
		PeerLocal:  sfu.NewPeer(msfu.MySFU.SFU),
		UserId:     claims.UserId,
		WriteQueue: make(chan []byte),
	}

	ClientMap[wsClient.UserId] = wsClient

	// 接收客户端的数据
	go wsClient.ReadMessage()
	// 发送数据给客户端
	go wsClient.WriteMessage()
}
