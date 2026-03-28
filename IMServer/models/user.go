package models

type User struct {
	UserId   string  `db:"user_id"`
	UserName string `db:"username"`
}

type Token struct {
	Token string `json:"token"`
}

type UserInfo struct {
	UserId string `json:"userId"`
	Token string `json:"token"`
}