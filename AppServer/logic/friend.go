package logic

import (
	"log"
	"strconv"
	"time"
	"water/config"
	"water/dao/mysql"
	"water/impl"
	"water/models"
	"water/protocol"

	"go.uber.org/zap"
	"google.golang.org/protobuf/proto"
)

func AddFriend(applyId int, userId int) error {
	data, err := proto.Marshal(&protocol.PushAddFriend{
		UserId: int32(applyId),
	});
	if err != nil {
		zap.L().Error("proto序列化失败")
		return nil
	}
	resp := &protocol.Common{
		ModuleId:  uint32(protocol.Module_IdFriend.Number()),
		ProtocolId: uint32(protocol.Friend_IdPushAddFriend.Number()),
		ReqId: config.PushAddFriend,
		Time: strconv.FormatInt(time.Now().UnixNano() / 1e6, 10),
		Data: data,
	}
	if _, ok := impl.ClientMap[userId]; !ok {
		log.Println(userId, "不在线")
	} else {
		impl.ClientMap[userId].SendMessage(resp)
	}
	return nil
}


func AgreeFriend(applyId int, userId int) error {
	// 保存数据库
	err := mysql.AgreeFriend(applyId, userId)
	if err != nil {
		return err
	}
	data, err := proto.Marshal(&protocol.PushAgreeFriend{
		UserId: int32(userId),
	});
	if err != nil {
		zap.L().Error("proto序列化失败")
		return nil
	}
	resp := &protocol.Common{
		ModuleId:  uint32(protocol.Module_IdFriend.Number()),
		ProtocolId: uint32(protocol.Friend_IdPushAgreeFriend.Number()),
		ReqId: config.PushAddFriend,
		Time: strconv.FormatInt(time.Now().UnixNano() / 1e6, 10),
		Data: data,
	}
	if _, ok := impl.ClientMap[userId]; !ok {
		log.Println(userId, "不在线")
	} else {
		impl.ClientMap[userId].SendMessage(resp)
	}
	return nil
}

func GetFriendList(userId int) (friendList []*models.Friend, err error)  {
	friendList, err = mysql.GetFriendList(userId)
	if err != nil {
		return nil, err
	}
	return friendList, nil
}