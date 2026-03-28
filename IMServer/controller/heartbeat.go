package controller

import (
	"lin.im/impl"
	"lin.im/protocol"

	"go.uber.org/zap"
	"google.golang.org/protobuf/proto"
)

func HeartbeatHandle(c impl.IClient, userId string, msg *protocol.Common) {
	switch msg.ProtocolId {
	case uint32(protocol.Module_IdHeartbeat.Number()):
		ReplyHeartbeat(c, userId, msg)
	default:
		ReplyHeartbeat(c, userId, msg)
	}
}

func ReplyHeartbeat(client impl.IClient, userId string, msg *protocol.Common) {
	data, err := proto.Marshal(&protocol.Empty{})
	if err != nil {
		zap.L().Error("proto序列化失败")
		return
	}
	resp := &protocol.Common{
		ModuleId:   uint32(protocol.Module_IdHeartbeat.Number()),
		ProtocolId: uint32(protocol.Heartbeat_IdResp.Number()),
		ReqId:      msg.ReqId,
		Time:       msg.Time,
		Data:       data,
	}
	client.SendMessage(resp)
}
