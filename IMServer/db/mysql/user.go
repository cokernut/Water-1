package mysql

import (
	"crypto/md5"
	"database/sql"
	"encoding/hex"
	"errors"

	"go.uber.org/zap"
	"lin.im/models"
)

const serect = "water@password"

// 定义 error的常量方便判断
var (
	UserAleadyExists = errors.New("用户已存在")
	WrongPassword    = errors.New("密码不正确")
	UserNoExists     = errors.New("用户不存在")
)

func GetUserNameById(id string) (username string, err error) {
	sqlStr := "select username " +
		" from user where user_id=?"
	err = db.Get(&username, sqlStr, id)
	return username, err
}

// dao层 其实就是将数据库操作 封装为函数 等待logic层 去调用她
func InsertUser(user *models.User) error {
	// 密码要加密保存
	sqlstr := `insert into user(user_id,username) values(?,?)`
	_, err := db.Exec(sqlstr, user.UserId, user.UserName)
	if err != nil {
		zap.L().Error("InsertUser dn error", zap.Error(err))
		return err
	}
	return nil
}

func GetToken(user *models.User) error {
	sqlStr := `select user_id,username from user where user_id=?`
	err := db.Get(user, sqlStr, user.UserId)
	if err == sql.ErrNoRows {
		return UserNoExists
	}
	if err != nil {
		return err
	}
	return nil
}

// CheckUserExist 检查数据库是否有该用户名
func CheckUserExist(username string) error {
	sqlstr := `select count(user_id) from user where username = ?`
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
