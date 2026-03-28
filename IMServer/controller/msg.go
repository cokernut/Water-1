package controller

import (
	"log"

	"go.uber.org/zap"
	"google.golang.org/protobuf/proto"
	"lin.im/impl"
	"lin.im/logic"
	"lin.im/models"
	"lin.im/protocol"
)

func MsgHandle(client impl.IClient, userId string, msg *protocol.Common) {
	switch msg.ProtocolId {
	case uint32(protocol.Msg_IdSendMsgReq.Number()):
		SendMsgReq(client, userId, msg)
	default:
		ReplyHeartbeat(client, userId, msg)
	}
}

func SendMsgReq(client impl.IClient, userId string, msg *protocol.Common) {
	sendMsgReq := protocol.SendMsgReq{}
	err := proto.Unmarshal(msg.Data, &sendMsgReq)
	if err != nil {
		zap.L().Error("SendMsgReq数据解析失败:", zap.Error(err))
		return
	}
	log.Println("SendMsgReq:", &sendMsgReq)

	message := &models.Message{
		SendId:      userId,
		TargetId:    sendMsgReq.TargetId,
		MessageType: sendMsgReq.MessageType,
		Content:     sendMsgReq.Content,
		Extend:      sendMsgReq.Extend,
	}

	messageId, time, err := logic.SendMsg(message)
	if err != nil {
		zap.L().Error("Message数据库插入数据失败")
		return
	}
	pushMsg, err := proto.Marshal(&protocol.PushMsg{
		SendId:      userId,
		TargetId:    sendMsgReq.TargetId,
		MessageType: sendMsgReq.MessageType,
		Content:     sendMsgReq.Content,
		Extend:      sendMsgReq.Extend,
		MessageId:   messageId,
		Time:        time,
	})
	if err != nil {
		zap.L().Error("proto序列化失败")
		return
	}

	log.Println("ClientMap:", &impl.ClientMap)

	pushResp := &protocol.Common{
		ModuleId:   uint32(protocol.Module_IdMsg.Number()),
		ProtocolId: uint32(protocol.Msg_IdPushMsg.Number()),
		ReqId:      300,
		Time:       msg.Time,
		Data:       pushMsg,
	}

	if _, ok := impl.ClientMap[sendMsgReq.TargetId]; !ok {
		log.Println(sendMsgReq.TargetId, "不在线")
	} else {
		impl.ClientMap[sendMsgReq.TargetId].SendMessage(pushResp)
	}

	data, err := proto.Marshal(&protocol.SendMsgResp{
		MessageId: messageId,
	})
	if err != nil {
		zap.L().Error("proto序列化失败")
		return
	}
	resp := &protocol.Common{
		ModuleId:   uint32(protocol.Module_IdMsg.Number()),
		ProtocolId: uint32(protocol.Msg_IdSendMsgResp.Number()),
		ReqId:      msg.ReqId,
		Time:       msg.Time,
		Data:       data,
	}
	client.SendMessage(resp)
}
