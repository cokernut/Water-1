package ws

import (
	"fmt"
	"log"

	"google.golang.org/protobuf/proto"
	"lin.rtc/pkg/sfu"
	"lin.rtc/protocol"

	"github.com/gorilla/websocket"
	"github.com/pion/webrtc/v3"
	"go.uber.org/zap"
)

type Client struct {
	Conn      *websocket.Conn
	PeerLocal *sfu.PeerLocal
	UserId    string
	// ReadQueue chan []byte
	WriteQueue chan []byte
	Offer      webrtc.SessionDescription
	// Config sfu.JoinConfig
}

func (c *Client) ReadMessage() {
	// c.Conn.SetReadLimit(4096)
	for {
		messageType, data, err := c.Conn.ReadMessage()
		// log.Println("读取数据：", messageType, "===", data)
		if err != nil {
			zap.L().Error("读取消息数据失败:", zap.Error(err))
			zap.L().Error("连接关闭:" + fmt.Sprint(c.UserId))
			c.Conn.Close()
			delete(ClientMap, c.UserId)
			break
		}
		switch messageType {
		case 1, 2:
			{
				//运用消息队列处理消息
				// c.ReadQueue <- data
				// 解析出数据
				message := protocol.Common{}
				err = proto.Unmarshal(data, &message)
				if err != nil {
					zap.L().Error("数据解析失败:", zap.Error(err))
					continue
				}
				// log.Println("消息数据：", &message)
				HandleMessage(c, &message)
			}
		case 8:
			{
				zap.L().Info("WebSocket已关闭")
				c.Conn.Close()
				delete(ClientMap, c.UserId)
				break
			}
		default:
			{
				continue
			}
		}
	}
}

func (c *Client) WriteMessage() {
	for {
		select {
		case data := <-c.WriteQueue:
			//注意类型，json用TextMessage  protobuf用BinaryMessage
			err := c.Conn.WriteMessage(websocket.BinaryMessage, data)
			if err != nil {
				zap.L().Error("发送消息失败", zap.Error(err))
				return
			}
		default:
			continue
		}
	}
}

func (c *Client) SendMessage(message *protocol.Common) {
	data, err := proto.Marshal(message)
	if err != nil {
		zap.L().Error("proto序列化失败")
		return
	}
	log.Println("sendMessage====", c.UserId, "======", message.ModuleId, "====", message.ProtocolId, "===", message.ReqId)
	c.WriteQueue <- data
}
