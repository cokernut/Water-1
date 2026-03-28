package logic

import (
	"encoding/json"
	"errors"
	"water/config"
	"water/dao/mysql"
	"water/models"

	"github.com/imroc/req/v3"
	"go.uber.org/zap"
)

type Response struct {
	Code int     `json:"code"`
	Msg  interface{} `json:"msg"`
	// omitempty 代表 data 为null 就不返回了
	Data interface{} `json:"data"`
}

var (
	IMRegisterFail = errors.New("IM注册失败")
)

func IMRegister(userId int, userName string) (error) {
	client := req.C().DevMode()
	var result *Response

	_, err := client.R().
		SetBody(&models.IMRegister{UserName: userName}).
		SetSuccessResult(&result).
		Post(config.IMHost + config.IMRegister)
	if err != nil {
		zap.L().Error("IM Register error", zap.Error(err))
		return err
	}

	if result.Code == 1000 {
		var imUser models.IMUserInfo
		jsonBytes, err := json.Marshal(result.Data)
		if err != nil {
			return err
		}
		json.Unmarshal(jsonBytes, &imUser)
		err = mysql.InsertImUser(userId, &imUser)
		if err != nil {
			return err
		}
	} else {
		return IMRegisterFail
	}
	return nil
}