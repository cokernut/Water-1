package logic

//logic 其实就是存放业务层的代码

import (
	"lin.im/db/mysql"
	"lin.im/models"
	"lin.im/util/jwt"
	"lin.im/util/snowflake"
)

func GetToken(data *models.ParamGetToken) (string, string, error) {
	user := models.User{
		UserId: data.UserId,
	}
	if err := mysql.GetToken(&user); err != nil {
		return "", "", err
	}
	token, err := jwt.GenToken(user.UserId)
	return user.UserId, token, err
}

func Register(register *models.ParamRegister) (string, string, error) {
	// 生成userid
	userId := snowflake.GenStringId()
	// 构造一个User db对象
	user := models.User{
		UserId:   userId,
		UserName: register.UserName,
	}
	// 保存数据库
	err := mysql.InsertUser(&user)
	if err != nil {
		return "", "", err
	}
	token, err := jwt.GenToken(user.UserId)
	return user.UserId, token, err
}

func RefreshToken(token string) (string, string, error) {
	user, err := jwt.ParseToken(token)
	return user.UserId, token, err
}
