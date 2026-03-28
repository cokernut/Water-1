package models

type User struct {
	UserId   int  `db:"id"`
	UserName string `db:"username"`
	Password string `db:"password"`
}

type Token struct {
	Token string `json:"token"`
}

type UserInfo struct {
	UserId int `json:"userId"`
	UserName string `json:"username"`
	Token string `json:"token"`
	IMUserId string `json:"imUserId"`
	IMToken string `json:"imToken"`
}

type OtherUserInfo struct {
	UserId int `json:"userId"`
	UserName string `json:"username"`
	IMUserId string `json:"imUserId"`
}