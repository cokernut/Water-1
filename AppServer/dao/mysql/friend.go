package mysql

import (
	"water/models"

	"go.uber.org/zap"
)

func AgreeFriend(applyId int, userId int) error {
	sqlstr := `insert into friend(user_1_id,user_2_id,status) values(?,?,?)`
	_, err := db.Exec(sqlstr, applyId, userId, 2)
	if err != nil {
		zap.L().Error("InsertUser dn error", zap.Error(err))
		return err
	}
	return nil
}

func GetFriendList(userId int) (friendList []*models.Friend, err error){
	sqlStr := `SELECT user.id, user.username, im_user.im_user_id
				FROM user
				INNER JOIN im_user ON user.id = im_user.user_id
				WHERE user.id IN (
					SELECT
						CASE
							WHEN friend.user_1_id = ? THEN friend.user_2_id
							ELSE friend.user_1_id
						END AS friend_id
					FROM friend
					WHERE (friend.user_1_id = ? OR friend.user_2_id = ?) AND friend.status = 2
				);`
	err = db.Select(&friendList, sqlStr, userId, userId, userId)
	if err != nil {
	   return nil, err
	}
	return friendList, nil
}