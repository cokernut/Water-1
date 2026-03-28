package models

type Community struct {
	Id	string `json:"id" db:"community_id"`
	Name	string `json:"name" db:"community_name"`
	Introdution string `json:"introdution" db:"introdution"`
}