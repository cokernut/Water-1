package logic

import (
	"water/dao/mysql"
	"water/models"
)

func GetCommunityList() (communityList []*models.Community, err error) {
	return mysql.GetCommunityList()
}

func GetCommunityById(id string) (model *models.Community, err error) {
	return mysql.GetCommunityById(id)
}