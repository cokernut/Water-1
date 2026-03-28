package ws

import (
	"fmt"
	"log"
	"water/impl"
	"water/protocol"

	"github.com/gorilla/websocket"
	"go.uber.org/zap"
	"google.golang.org/protobuf/proto"
)

type Client struct {
	Conn       *websocket.Conn
	UserId     int
	WriteQueue chan []byte
}

func (c *Client) ReadMessage() {
	// c.Conn.SetReadLimit(4096)
	for {
		messageType, data, err := c.Conn.ReadMessage()
		log.Println("读取数据：", messageType, "===", data)
		if err != nil {
			zap.L().Error("读取消息数据失败:", zap.Error(err))
			zap.L().Error("连接关闭:" + fmt.Sprint(c.UserId))
			c.Conn.Close()
			delete(impl.ClientMap, c.UserId)
			break
		}
		switch messageType {
		case 1, 2:
			{
				//运用消息队列处理消息
				// 解析出数据
				message := protocol.Common{}
				err = proto.Unmarshal(data, &message)
				if err != nil {
					zap.L().Error("数据解析失败:", zap.Error(err))
					continue
				}
				log.Println("消息数据：", &message)
				ReceiveMessage(c, c.UserId, &message)
			}
		case 8:
			{
				zap.L().Info("WebSocket已关闭")
				c.Conn.Close()
				delete(impl.ClientMap, c.UserId)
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
	log.Println("sendMessage====", message, "====", data)
	c.WriteQueue <- data
}
