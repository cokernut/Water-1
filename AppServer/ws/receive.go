package ws

import (
	"water/controller"
	"water/impl"
	"water/protocol"
)

func ReceiveMessage(c impl.IClient, userId int, msg *protocol.Common) {
	switch msg.ModuleId {
		case uint32(protocol.Module_IdHeartbeat.Number()):
			controller.HeartbeatMessage(c, userId, msg)
		default:
			controller.HeartbeatMessage(c, userId, msg)
	}
}
