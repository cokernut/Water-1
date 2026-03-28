package controller

import (
	"errors"

	"github.com/gin-gonic/gin"
)

const ContextUserNameKey = "username"
const ContextUserIdKey = "userid"

var (
	ErrorNotLogin = errors.New("no login")
)

func GetCurrentUserId(c *gin.Context) (int, error) {
	userId, ok := c.Get(ContextUserIdKey)
	if !ok {
		return 0, ErrorNotLogin
	}
	return userId.(int), nil
}

func GetCurrentUserName(c *gin.Context) (string, error) {
	userName, ok := c.Get(ContextUserIdKey)
	if !ok {
		return "", ErrorNotLogin
	}
	return userName.(string), nil
}
