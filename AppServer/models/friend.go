package models

type AddFriend struct {
	UserId int `json:"userId"`
}

type Friend struct {
	UserId int `json:"userId" db:"id"`
	UserName string `json:"username" db:"username"`
	IMUserId string `json:"imUserId" db:"im_user_id"`
}