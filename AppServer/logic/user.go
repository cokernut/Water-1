package logic

//logic 其实就是存放业务层的代码

import (
	"water/dao/mysql"
	"water/models"
	"water/pkg/jwt"

	"go.uber.org/zap"
)

func Login(login *models.ParamLogin) (*models.UserInfo, error) {
	user := models.User{
		UserName: login.UserName,
		Password: login.Password,
	}
	if err := mysql.Login(&user); err != nil {
		return nil, err
	}
	token, err := jwt.GenToken(user.UserName, user.UserId)
	if err != nil {
		return nil, err
	}
	count, err := mysql.CheckIMUserExist(user.UserId)
	if err != nil {
		zap.L().Error("CheckUserExist dn error", zap.Error(err))
	}
	if (count < 1) {
		err = IMRegister(user.UserId, user.UserName)
		if err != nil {
			zap.L().Error("CheckUserExist dn error", zap.Error(err))
		}
	}
	imUser, err := mysql.SelectIMUser(user.UserId)
	if err != nil {
		return nil, err
	}
	infoObj := models.UserInfo{
		Token: token,
		UserId: user.UserId,
		UserName: user.UserName,
		IMUserId: imUser.UserId,
		IMToken: imUser.Token,
	}
	return &infoObj, err
}

func Register(register *models.ParamRegister) (err error) {
	// 判断用户是否存在
	err = mysql.CheckUserExist(register.UserName)
	if err != nil {
		// db 出错
		return err
	}
	// 生成userid
	// userId := snowflake.GenId()
	// 构造一个User db对象
	user := models.User{
		// UserId:   userId,
		UserName: register.UserName,
		Password: register.Password,
	}
	// 保存数据库
	userId, err := mysql.InsertUser(&user)
	if err != nil {
		return err
	}
	err = IMRegister(userId, user.UserName)
	if err != nil {
		return err
	}
	return nil
}

func RefreshToken(token string)  (*models.UserInfo, error)  {
	user, err := jwt.ParseToken(token)
	if err != nil {
		return nil, err
	}
	imUser, err := mysql.SelectIMUser(user.UserId)
	if err != nil {
		return nil, err
	}
	infoObj := models.UserInfo{
		Token: token,
		UserId: user.UserId,
		UserName: user.UserName,
		IMUserId: imUser.UserId,
		IMToken: imUser.Token,
	}
	return &infoObj, err
}

func AutoLogin(token string) (*models.UserInfo, error)  {
	user, err := jwt.ParseToken(token)
	if err != nil {
		return nil, err
	}
	imUser, err := mysql.SelectIMUser(user.UserId)
	if err != nil {
		return nil, err
	}
	infoObj := models.UserInfo{
		Token: token,
		UserId: user.UserId,
		UserName: user.UserName,
		IMUserId: imUser.UserId,
		IMToken: imUser.Token,
	}
	return &infoObj, err
}