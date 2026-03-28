package controller

import (
	"errors"

	"github.com/gin-gonic/gin"
	"github.com/go-playground/validator/v10"
	"go.uber.org/zap"
	"lin.im/db/mysql"
	"lin.im/logic"
	"lin.im/models"
)

// LoginHandler 用户登录接口
// @Router /api/v1/login [post]
// @Summary 登录接口
// @Accept application/json
// @Produce application/json
// @Param login body _RequestLogin true "登录请求需要上传的json"
// @Success 200 {object} _ResponseLogin
func GetToken(c *gin.Context) {
	p := new(models.ParamGetToken)

	if err := c.ShouldBindJSON(p); err != nil {
		zap.L().Error("LoginHandler with invalid param", zap.Error(err))
		// 因为有的错误 比如json格式不对的错误 是不属于validator错误的 自然无法翻译，所以这里要做类型判断
		errs, ok := err.(validator.ValidationErrors)
		if !ok {
			ResponseError(c, CodeInvalidParam)
		} else {
			ResponseErrorWithMsg(c, CodeInvalidParam, removeTopStruct(errs.Translate(trans)))
		}
		return
	}

	// 业务处理
	userId, token, err := logic.GetToken(p)
	if err != nil {
		// 可以在日志中 看出 到底是哪些用户不存在
		zap.L().Error("login failed", zap.String("userid", p.UserId), zap.Error(err))
		if errors.Is(err, mysql.WrongPassword) {
			ResponseError(c, CodeInvalidPassword)
		} else {
			ResponseError(c, CodeServerBusy)
		}
		return
	}
	infoObj := models.UserInfo{
		Token:  token,
		UserId: userId,
	}
	ResponseSuccess(c, infoObj)
}

func RegisterHandler(c *gin.Context) {
	// 获取参数和参数校验
	p := new(models.ParamRegister)
	// 这里只能校验下 是否是标准的json格式 之类的 比较简单
	if err := c.ShouldBindJSON(p); err != nil {
		zap.L().Error("RegisterHandler with invalid param", zap.Error(err))
		// 因为有的错误 比如json格式不对的错误 是不属于validator错误的 自然无法翻译，所以这里要做类型判断
		errs, ok := err.(validator.ValidationErrors)
		if !ok {
			ResponseError(c, CodeInvalidParam)
		} else {
			ResponseErrorWithMsg(c, CodeInvalidParam, removeTopStruct(errs.Translate(trans)))
		}
		return
	}
	// 业务处理
	userId, token, err := logic.Register(p)
	if err != nil {
		zap.L().Error("register failed", zap.String("username", p.UserName), zap.Error(err))
		if errors.Is(err, mysql.UserAleadyExists) {
			ResponseError(c, CodeUserExist)
		} else {
			ResponseError(c, CodeInvalidParam)
		}
		return
	}
	infoObj := models.UserInfo{
		Token:  token,
		UserId: userId,
	}
	ResponseSuccess(c, infoObj)
}

func RefreshToken(c *gin.Context) {
	p := new(models.Token)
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

	zap.L().Info("AutoLogin token:" + p.Token)
	if len(p.Token) == 0 {
		zap.L().Error("RefreshToken failed token empty")
		ResponseError(c, CodeTokenIsEmpty)
		return
	}
	// 业务处理,刷新token
	userId, token, err := logic.RefreshToken(p.Token)
	if err != nil {
		// 可以在日志中 看出 到底是哪些用户不存在
		zap.L().Error("RefreshToken failed")
		return
	}
	infoObj := models.UserInfo{
		Token:  token,
		UserId: userId,
	}
	ResponseSuccess(c, infoObj)
}
