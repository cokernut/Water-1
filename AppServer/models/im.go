package models

type IMRegister struct {
	UserName string `json:"userName"`
}

type IMUserInfo struct {
	UserId string `json:"userId" db:"im_user_id"`
	Token string `json:"token" db:"im_token"`
}
