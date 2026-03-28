package mysql

import (
	"water/models"

	"go.uber.org/zap"
)

// dao层 其实就是将数据库操作 封装为函数 等待logic层 去调用她
func InsertImUser(userId int, imUser *models.IMUserInfo) error {
	// 密码要加密保存
	sqlstr := `insert into im_user(user_id, im_user_id, im_token) values(?,?,?)`
	_, err := db.Exec(sqlstr, userId, imUser.UserId, imUser.Token)
	if err != nil {
		zap.L().Error("InsertUser dn error", zap.Error(err))
		return err
	}
	return nil
}

func SelectIMUser(userId int) (imUser *models.IMUserInfo, err error) {
	imUser = new(models.IMUserInfo)
	sqlstr := "select im_user_id, im_token from im_user where user_id=?"
	err = db.Get(imUser, sqlstr, userId)
	if err != nil {
		zap.L().Error("InsertUser dn error", zap.Error(err))
		return nil, err
	}
	return imUser, nil
}

func CheckIMUserExist(userId int) (int, error) {
	sqlstr := `select count(id) from im_user where user_id = ?`
	var count int
	err := db.Get(&count, sqlstr, userId)
	if err != nil {
		zap.L().Error("CheckUserExist dn error", zap.Error(err))
		return 0, err
	}
	if count > 0 {
		return 0, UserAleadyExists
	}
	return count, nil
}