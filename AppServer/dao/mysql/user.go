package mysql

import (
	"crypto/md5"
	"database/sql"
	"encoding/hex"
	"errors"
	"water/models"

	"go.uber.org/zap"
)

const serect = "water@password"

// 定义 error的常量方便判断
var (
	UserAleadyExists = errors.New("用户已存在")
	WrongPassword    = errors.New("密码不正确")
	UserNoExists     = errors.New("用户不存在")
)

func GetUserNameById(userId int) (username string, err error) {
	sqlStr := "select username from user where user_id=?"
	err = db.Get(&username, sqlStr, userId)
	return username, err
}



// dao层 其实就是将数据库操作 封装为函数 等待logic层 去调用她
func InsertUser(user *models.User) (int, error) {
	// 密码要加密保存
	user.Password = encryptPassword(user.Password)
	sqlstr := `insert into user(username,password) values(?,?)`
	result, err := db.Exec(sqlstr, user.UserName, user.Password)
	if err != nil {
		zap.L().Error("InsertUser dn error", zap.Error(err))
		return 0, err
	}
	userId, _ := result.LastInsertId()
	return int(userId), nil
	// var userId int
	// sqlStr := "select id from user where username=?"
	// err = db.Get(&userId, sqlStr, user.UserName)
	// if err != nil {
	// 	zap.L().Error("select User dn error", zap.Error(err))
	// 	return 0, err
	// }
	// return userId, nil
}

//登录
func Login(user *models.User) error {
	oldPassword := user.Password
	sqlStr := `select id,username,password from user where username=?`
	err := db.Get(user, sqlStr, user.UserName)
	if err == sql.ErrNoRows {
		return UserNoExists
	}
	if err != nil {
		return err
	}
	if encryptPassword(oldPassword) != user.Password {
		return WrongPassword
	}
	return nil
}

// CheckUserExist 检查数据库是否有该用户名
func CheckUserExist(username string) error {
	sqlstr := `select count(id) from user where username = ?`
	var count int
	err := db.Get(&count, sqlstr, username)
	if err != nil {
		zap.L().Error("CheckUserExist dn error", zap.Error(err))
		return err
	}
	if count > 0 {
		return UserAleadyExists
	}
	return nil
}

// 加密密码
func encryptPassword(password string) string {
	h := md5.New()
	h.Write([]byte(serect))
	return hex.EncodeToString(h.Sum([]byte(password)))
}
