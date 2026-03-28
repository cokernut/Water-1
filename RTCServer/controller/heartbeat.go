package controller

import (
	"go.uber.org/zap"
	"google.golang.org/protobuf/proto"
	"lin.rtc/protocol"
)

func ReplyHeartbeat(userId string, msg *protocol.Common) (resp *protocol.Common) {
	data, err := proto.Marshal(&protocol.Empty{})
	if err != nil {
		zap.L().Error("proto序列化失败")
		return
	}
	resp = &protocol.Common{
		ModuleId:   uint32(protocol.Module_IdHeartbeat.Number()),
		ProtocolId: uint32(protocol.Heartbeat_IdResp.Number()),
		ReqId:      msg.ReqId,
		Time:       msg.Time,
		Data:       data,
	}
	return resp
}
