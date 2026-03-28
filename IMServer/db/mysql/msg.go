package mysql

import (
	"strconv"
	"time"

	"go.uber.org/zap"
	"lin.im/models"
)

func InsertMessage(message *models.Message) (string, error) {
	time := time.Now().UnixNano() / 1e6
	sqlstr := `insert into message(message_id, send_id, target_id, content, extend, message_type, create_time, state) values(?,?,?,?,?,?,?,?)`
	_, err := db.Exec(sqlstr, message.MessageId, message.SendId, message.TargetId, message.Content, message.Extend, message.MessageType, time, 1)
	if err != nil {
		zap.L().Error("InsertMessage dn error", zap.Error(err))
		return strconv.FormatInt(time, 10), err
	}
	return strconv.FormatInt(time, 10), nil
}
