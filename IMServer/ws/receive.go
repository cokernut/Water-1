package ws

import (
	"lin.im/controller"
	"lin.im/impl"
	"lin.im/protocol"
)

func ReceiveMessage(c impl.IClient, userId string, msg *protocol.Common) {
	switch msg.ModuleId {
	case uint32(protocol.Module_IdHeartbeat.Number()):
		controller.HeartbeatHandle(c, userId, msg)
	case uint32(protocol.Module_IdMsg.Number()):
		controller.MsgHandle(c, userId, msg)
	default:
		controller.HeartbeatHandle(c, userId, msg)
	}
}
