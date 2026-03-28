package logic

import (
	"lin.im/db/mysql"
	"lin.im/models"
	"lin.im/util/snowflake"
)

func SendMsg(message *models.Message) (string, string, error) {
	messageId := snowflake.GenBase32Id()
	message.MessageId = messageId
	time, err := mysql.InsertMessage(message)
	if err != nil {
		return "", "", err
	}
	return messageId, time, nil
}
