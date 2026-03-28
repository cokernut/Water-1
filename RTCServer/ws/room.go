package ws

import (
	"encoding/json"
	"log"
	"strconv"
	"time"

	"github.com/google/uuid"
	"github.com/pion/webrtc/v3"
	"go.uber.org/zap"
	"google.golang.org/protobuf/proto"

	"lin.rtc/pkg/sfu"
	"lin.rtc/protocol"
)

var RoomMap map[string]*Room = make(map[string]*Room, 0)

type Trickle struct {
	Target    int                     `json:"target"`
	Candidate webrtc.ICECandidateInit `json:"candidate"`
}

const (
	RoomType_Call = 0 //通话
	RoomType_Live = 1 //直播间
)

type Room struct {
	Id      string
	Type    int
	Clients []*Client
	// Session *sfu.Session
}

func SignalHandle(c *Client, msg *protocol.Common) {
	switch msg.ProtocolId {
	case uint32(protocol.Signal_IdCallReq.Number()):
		CallMessage(c, msg)
	case uint32(protocol.Signal_IdAcceptReq.Number()):
		AcceptMessage(c, msg)
	case uint32(protocol.Signal_IdHangupReq.Number()):
		HangupMessage(c, msg)
	case uint32(protocol.Signal_IdCreateReq.Number()):
		CreateMessage(c, msg)
	case uint32(protocol.Signal_IdJoinReq.Number()):
		JoinMessage(c, msg)
	case uint32(protocol.Signal_IdLeaveReq.Number()):
	case uint32(protocol.Signal_IdOfferReq.Number()):
		OfferMessage(c, msg)
	case uint32(protocol.Signal_IdAnswerMsg.Number()):
		AnswerMessage(c, msg)
	case uint32(protocol.Signal_IdTrickle.Number()):
		TrickleMessage(c, msg)
	default:
	}
}

func CallMessage(c *Client, msg *protocol.Common) {
	roomId := uuid.New().String()
	log.Println(" UserId:", c.UserId, "roomId:", roomId)
	room := &Room{
		roomId,
		RoomType_Call,
		[]*Client{c},
	}

	RoomMap[roomId] = room
	call := protocol.CallReq{}
	err := proto.Unmarshal(msg.Data, &call)
	if err != nil {
		zap.L().Error("CallMessage数据解析失败:", zap.Error(err))
		return
	}
	log.Println("Call消息数据:", &call)

	pushCall, err := proto.Marshal(&protocol.PushCall{
		CallId:   c.UserId,
		TargetId: call.TargetId,
		RoomId:   roomId,
	})
	if err != nil {
		zap.L().Error("proto序列化失败")
		return
	}

	pushResp := &protocol.Common{
		ModuleId:   uint32(protocol.Module_IdSignal.Number()),
		ProtocolId: uint32(protocol.Signal_IdPushCall.Number()),
		ReqId:      200,
		Time:       msg.Time,
		Data:       pushCall,
	}
	if client, ok := ClientMap[call.TargetId]; !ok {
		log.Println(call.TargetId, "不在线")
	} else {
		client.SendMessage(pushResp)
	}

	data, err := proto.Marshal(&protocol.CallResp{
		Result: protocol.SignalResult_Success,
		RoomId: roomId,
	})
	if err != nil {
		zap.L().Error("proto序列化失败")
		return
	}
	resp := &protocol.Common{
		ModuleId:   uint32(protocol.Module_IdSignal.Number()),
		ProtocolId: uint32(protocol.Signal_IdCallResp.Number()),
		ReqId:      msg.ReqId,
		Time:       msg.Time,
		Data:       data,
	}
	c.SendMessage(resp)
}

func AcceptMessage(c *Client, msg *protocol.Common) {
	accept := protocol.AcceptReq{}
	err := proto.Unmarshal(msg.Data, &accept)
	if err != nil {
		zap.L().Error("AcceptMessage数据解析失败:", zap.Error(err))
		return
	}
	log.Println("AcceptMessage消息数据:", &accept)

	RoomMap[accept.RoomId].Clients = append(RoomMap[accept.RoomId].Clients, c)

	result, err := proto.Marshal(&protocol.CallResult{
		Result:   protocol.SignalResult_Accept,
		CallId:   accept.CallId,
		TargetId: accept.TargetId,
		RoomId:   accept.RoomId,
	})
	if err != nil {
		zap.L().Error("proto序列化失败")
		return
	}
	callResult := &protocol.Common{
		ModuleId:   msg.ModuleId,
		ProtocolId: uint32(protocol.Signal_IdCallResult.Number()),
		ReqId:      201,
		Time:       msg.Time,
		Data:       result,
	}
	if client, ok := ClientMap[accept.CallId]; !ok {
		log.Println(accept.CallId, "不在线")
	} else {
		client.SendMessage(callResult)
	}

	data, err := proto.Marshal(&protocol.AcceptResp{
		Result: protocol.SignalResult_Success,
		RoomId: accept.RoomId,
	})
	if err != nil {
		zap.L().Error("proto序列化失败")
		return
	}
	resp := &protocol.Common{
		ModuleId:   uint32(protocol.Module_IdSignal.Number()),
		ProtocolId: uint32(protocol.Signal_IdAcceptResp.Number()),
		ReqId:      msg.ReqId,
		Time:       msg.Time,
		Data:       data,
	}
	c.SendMessage(resp)
}

func HangupMessage(c *Client, msg *protocol.Common) {
	hangup := protocol.HangupReq{}
	err := proto.Unmarshal(msg.Data, &hangup)
	if err != nil {
		zap.L().Error("HangupMessage数据解析失败:", zap.Error(err))
		return
	}
	log.Println("HangupMessage消息数据:", &hangup)

	//关闭连接，销毁房间
	for _, client := range RoomMap[hangup.RoomId].Clients {
		client.PeerLocal.Close()
	}
	delete(RoomMap, hangup.RoomId)

	result, err := proto.Marshal(&protocol.PushHangup{
		CallId:   hangup.CallId,
		TargetId: hangup.TargetId,
		RoomId:   hangup.RoomId,
	})
	if err != nil {
		zap.L().Error("proto序列化失败")
		return
	}
	hangupResult := &protocol.Common{
		ModuleId:   msg.ModuleId,
		ProtocolId: uint32(protocol.Signal_IdPushHangup.Number()),
		ReqId:      201,
		Time:       msg.Time,
		Data:       result,
	}
	// 给对方发送挂断消息
	if hangup.CallId == c.UserId {
		if client, ok := ClientMap[hangup.TargetId]; !ok {
			log.Println(hangup.TargetId, "不在线")
		} else {
			client.SendMessage(hangupResult)
		}
	} else {
		if client, ok := ClientMap[hangup.CallId]; !ok {
			log.Println(hangup.CallId, "不在线")
		} else {
			client.SendMessage(hangupResult)
		}
	}

	data, err := proto.Marshal(&protocol.HangupResp{
		Result: protocol.SignalResult_Success,
	})
	if err != nil {
		zap.L().Error("proto序列化失败")
		return
	}
	resp := &protocol.Common{
		ModuleId:   uint32(protocol.Module_IdSignal.Number()),
		ProtocolId: uint32(protocol.Signal_IdHangupResp.Number()),
		ReqId:      msg.ReqId,
		Time:       msg.Time,
		Data:       data,
	}
	c.SendMessage(resp)
}

func CreateMessage(c *Client, msg *protocol.Common) (resp *protocol.Common) {
	data, err := proto.Marshal(&protocol.Empty{})
	if err != nil {
		zap.L().Error("proto序列化失败")
		return
	}
	resp = &protocol.Common{
		ModuleId:   msg.ModuleId,
		ProtocolId: uint32(protocol.Signal_IdJoinResp.Number()),
		ReqId:      msg.ReqId,
		Time:       msg.Time,
		Data:       data,
	}
	return resp
}

func JoinMessage(c *Client, msg *protocol.Common) {
	joinData := protocol.JoinReq{}
	err := proto.Unmarshal(msg.Data, &joinData)
	if err != nil {
		zap.L().Error("JoinMessage数据解析失败:", zap.Error(err))
		return
	}
	log.Println("Call消息数据:", &joinData)
	var offer *webrtc.SessionDescription
	err = json.Unmarshal([]byte(joinData.Offer), &offer)
	if err != nil {
		log.Println("error parsing offer:", err)
		zap.L().Error("error parsing offer:", zap.Error(err))
		return
	}
	c.Offer = *offer

	var config sfu.JoinConfig
	configMap := make(map[string]bool)
	err = json.Unmarshal([]byte(joinData.JoinConfig), &configMap)
	if err != nil {
		log.Println("error parsing config:", err)
		zap.L().Error("error parsing config:", zap.Error(err))
		return
	}
	config.NoPublish = configMap["noPublish"]
	config.NoSubscribe = configMap["noSubscribe"]
	config.NoAutoSubscribe = configMap["noAutoSubscribe"]

	c.PeerLocal.OnOffer = func(offer *webrtc.SessionDescription) {
		log.Println("===c.OnOffer==")
		offerStr, _ := json.Marshal(offer)
		offerData, err := proto.Marshal(&protocol.PushOffer{
			Offer: string(offerStr),
		})
		if err != nil {
			zap.L().Error("proto序列化失败")
			return
		}

		offerResp := &protocol.Common{
			ModuleId:   uint32(protocol.Module_IdSignal.Number()),
			ProtocolId: uint32(protocol.Signal_IdPushOffer.Number()),
			ReqId:      202,
			Time:       strconv.FormatInt(time.Now().UnixNano()/1e6, 10),
			Data:       offerData,
		}
		c.SendMessage(offerResp)
	}

	c.PeerLocal.OnIceCandidate = func(candidate *webrtc.ICECandidateInit, target int) {
		log.Println("===c.OnIceCandidate==", candidate, target)
		trickle := &Trickle{
			Candidate: *candidate,
			Target:    target,
		}
		trickleStr, _ := json.Marshal(trickle)
		log.Println("===c.OnIceCandidate==11====", trickle, "=====", trickleStr)
		trickleData, err := proto.Marshal(&protocol.TrickleMsg{
			Trickle: string(trickleStr),
		})
		if err != nil {
			zap.L().Error("proto序列化失败")
			return
		}

		trickleResp := &protocol.Common{
			ModuleId:   uint32(protocol.Module_IdSignal.Number()),
			ProtocolId: uint32(protocol.Signal_IdTrickle.Number()),
			ReqId:      203,
			Time:       strconv.FormatInt(time.Now().UnixNano()/1e6, 10),
			Data:       trickleData,
		}
		c.SendMessage(trickleResp)
	}
	err = c.PeerLocal.Join(joinData.RoomId, joinData.UserId, config)
	if err != nil {
		log.Println("===c.PeerLocal.Join error==", err)
	}
	answer, err := c.PeerLocal.Answer(c.Offer)
	if err != nil {
		log.Println("===c.PeerLocal.Answer error==", err)
	}
	answerStr, _ := json.Marshal(answer)
	joinRespData, err := proto.Marshal(&protocol.JoinResp{
		Result: protocol.SignalResult_Success,
		RoomId: joinData.RoomId,
		Answer: string(answerStr),
	})
	if err != nil {
		zap.L().Error("proto序列化失败")
		return
	}

	joinResp := &protocol.Common{
		ModuleId:   uint32(protocol.Module_IdSignal.Number()),
		ProtocolId: uint32(protocol.Signal_IdJoinResp.Number()),
		ReqId:      msg.ReqId,
		Time:       msg.Time,
		Data:       joinRespData,
	}
	c.SendMessage(joinResp)
}

func OfferMessage(c *Client, msg *protocol.Common) {
	offerReq := protocol.OfferReq{}
	err := proto.Unmarshal(msg.Data, &offerReq)
	if err != nil {
		zap.L().Error("OfferMessage数据解析失败:", zap.Error(err))
		return
	}
	// log.Println("OfferMessage消息数据:", &offerReq)

	var offer *webrtc.SessionDescription
	err = json.Unmarshal([]byte(offerReq.Offer), &offer)
	if err != nil {
		zap.L().Error("connect: error parsing offer:", zap.Error(err))
		return
	}

	answer, err := c.PeerLocal.Answer(*offer)
	if err != nil {
		log.Println("===c.PeerLocal.Answer error==")
	}

	answerStr, _ := json.Marshal(answer)
	offerRespData, err := proto.Marshal(&protocol.OfferResp{
		Answer: string(answerStr),
	})
	if err != nil {
		zap.L().Error("proto序列化失败")
		return
	}

	resp := &protocol.Common{
		ModuleId:   uint32(protocol.Module_IdSignal.Number()),
		ProtocolId: uint32(protocol.Signal_IdOfferResp.Number()),
		ReqId:      msg.ReqId,
		Time:       msg.Time,
		Data:       offerRespData,
	}
	c.SendMessage(resp)
}

func AnswerMessage(c *Client, msg *protocol.Common) {
	answerData := protocol.AnswerMsg{}
	err := proto.Unmarshal(msg.Data, &answerData)
	if err != nil {
		zap.L().Error("AnswerMessage数据解析失败:", zap.Error(err))
		return
	}
	log.Println("AnswerMessage消息数据：", &answerData)

	var answer *webrtc.SessionDescription
	err = json.Unmarshal([]byte(answerData.Answer), &answer)
	if err != nil {
		zap.L().Error("connect: error parsing offer:", zap.Error(err))
		return
	}
	err = c.PeerLocal.SetRemoteDescription(*answer)
	if err != nil {
		zap.L().Error("SetRemoteDescription失败:", zap.Error(err))
	}
}

func TrickleMessage(c *Client, msg *protocol.Common) {
	trickleData := protocol.TrickleMsg{}
	err := proto.Unmarshal(msg.Data, &trickleData)
	if err != nil {
		zap.L().Error("TrickleMessage数据解析失败:", zap.Error(err))
		return
	}
	log.Println("TrickleMessage消息数据:", &trickleData)

	var trickle Trickle
	err = json.Unmarshal([]byte(trickleData.Trickle), &trickle)
	if err != nil {
		zap.L().Error("trickleData数据解析失败:", zap.Error(err))
		return
	}

	err = c.PeerLocal.Trickle(trickle.Candidate, trickle.Target)
	if err != nil {
		zap.L().Error("PeerLocal.Trickle失败:", zap.Error(err))
		return
	}
}
