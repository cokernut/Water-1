package ws

import (
	"lin.rtc/controller"
	"lin.rtc/protocol"
)

func HeartbeatHandle(c *Client, msg *protocol.Common) {
	switch msg.ProtocolId {
	case uint32(protocol.Heartbeat_IdReq.Number()):
		resp := controller.ReplyHeartbeat(c.UserId, msg)
		c.SendMessage(resp)
	default:
		resp := controller.ReplyHeartbeat(c.UserId, msg)
		c.SendMessage(resp)
	}
}
