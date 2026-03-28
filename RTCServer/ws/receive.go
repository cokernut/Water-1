package ws

import (
	"lin.rtc/protocol"
)

func HandleMessage(c *Client, msg *protocol.Common) {
	switch msg.ModuleId {
	case uint32(protocol.Module_IdHeartbeat.Number()):
		HeartbeatHandle(c, msg)
	case uint32(protocol.Module_IdSignal.Number()):
		SignalHandle(c, msg)
	default:
		HeartbeatHandle(c, msg)
	}
}
