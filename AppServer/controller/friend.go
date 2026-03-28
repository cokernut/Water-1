package controller

import (
	"water/logic"
	"water/models"

	"github.com/gin-gonic/gin"
	"github.com/go-playground/validator/v10"
	"go.uber.org/zap"
)

func AddFriend(c *gin.Context) {
	p := new(models.AddFriend)
	if err := c.ShouldBindJSON(p); err != nil {
		zap.L().Error("AutoLogin with invalid param", zap.Error(err))
		// 因为有的错误 比如json格式不对的错误 是不属于validator错误的 自然无法翻译，所以这里要做类型判断
		errs, ok := err.(validator.ValidationErrors)
		if !ok {
			ResponseError(c, CodeInvalidParam)
		} else {
			ResponseErrorWithMsg(c, CodeInvalidParam, removeTopStruct(errs.Translate(trans)))
		}
		return
	}

	zap.L().Info("AddFriend:", zap.Int("applyId:", c.GetInt(ContextUserIdKey)), zap.Int("userId:", p.UserId))
	if p.UserId <= 0 {
		zap.L().Error("AddFriend failed")
		ResponseError(c, CodeUserAbsent)
		return
	}
	// 业务处理,刷新
	err := logic.AddFriend(c.GetInt(ContextUserIdKey), p.UserId)
	if err != nil {
		// 可以在日志中 看出 到底是哪些用户不存在
		zap.L().Error("AddFriend failed")
		return
	}
	ResponseSuccess(c, "success")
}

func AgreeFriend(c *gin.Context) {
	p := new(models.AddFriend)
	if err := c.ShouldBindJSON(p); err != nil {
		zap.L().Error("AutoLogin with invalid param", zap.Error(err))
		// 因为有的错误 比如json格式不对的错误 是不属于validator错误的 自然无法翻译，所以这里要做类型判断
		errs, ok := err.(validator.ValidationErrors)
		if !ok {
			ResponseError(c, CodeInvalidParam)
		} else {
			ResponseErrorWithMsg(c, CodeInvalidParam, removeTopStruct(errs.Translate(trans)))
		}
		return
	}

	zap.L().Info("AgreeFriend:", zap.Int("applyId:",  p.UserId), zap.Int("userId:", c.GetInt(ContextUserIdKey)))
	if p.UserId <= 0 {
		zap.L().Error("AgreeFriend failed")
		ResponseError(c, CodeTokenIsEmpty)
		return
	}
	// 业务处理,刷新token
	err := logic.AgreeFriend(p.UserId, c.GetInt(ContextUserIdKey))
	if err != nil {
		// 可以在日志中 看出 到底是哪些用户不存在
		zap.L().Error("AgreeFriend failed")
		return
	}
	ResponseSuccess(c, "success")
}

func GetFriendList(c *gin.Context) {
	data, err := logic.GetFriendList(c.GetInt(ContextUserIdKey))
	if err != nil {
		zap.L().Error("GetFriendList error", zap.Error(err))
		ResponseError(c, CodeServerBusy)
		return
	}
	ResponseSuccess(c, data)
}

