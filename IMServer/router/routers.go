package router

import (
	"github.com/gin-contrib/pprof"
	"github.com/gin-gonic/gin"
	"lin.im/controller"
	"lin.im/logger"
	"lin.im/ws"
)

func Setup(mode string) *gin.Engine {
	if mode == gin.ReleaseMode {
		gin.SetMode(mode)
	}
	router := gin.New()
	// 最重要的就是这个日志库
	router.Use(logger.GinLogger(), logger.GinRecovery(true))
	//v1 版本的路由
	v1 := router.Group("/api/v1")
	{
		v1.GET("/ws/:token", ws.WS)
		v1.POST("/register", controller.RegisterHandler)
		// 登录
		v1.POST("/getToken", controller.GetToken)
		v1.POST("/refreshToken", controller.RefreshToken)
	}
	// 注册pprof 相关路由
	pprof.Register(router)

	return router
}
