package router

import (
	"net/http"
	"water/controller"
	"water/logger"
	"water/middleware"
	"water/ws"

	_ "water/docs"

	"github.com/gin-contrib/pprof"
	"github.com/gin-gonic/gin"
	swaggerFiles "github.com/swaggo/files"
	swagger "github.com/swaggo/gin-swagger"
	"go.uber.org/zap"
)

func Setup(mode string) *gin.Engine {
	if mode == gin.ReleaseMode {
		gin.SetMode(mode)
	}
	router := gin.New()
	// 最重要的就是这个日志库
	router.Use(logger.GinLogger(), logger.GinRecovery(true))
	// 解决网页跨域问题
	// router.Use(middleware.CrossMiddleware("http://localhost:5555"))
	router.StaticFS("/web", http.Dir("../web"))
	router.LoadHTMLFiles("./html/dist/index.html")
	router.Static("/css","./html/dist/css")
	router.Static("/js","./html/dist/js")
	router.Static("/img","./html/dist/img")

	router.GET("/vue", func(context *gin.Context) {
		context.HTML(http.StatusOK, "index.html", nil)
	})

	router.GET("/ping", func(c *gin.Context) {
		c.JSON(200, gin.H{
			"message": "pong",
		})
	})

	router.GET("/", func(context *gin.Context) {
		context.String(http.StatusOK, "ok")
	})

	//swagger 接口文档
	// http://localhost:8080/swagger/index.html 可以看到接口文档
	router.GET("/swagger/*any", swagger.WrapHandler(swaggerFiles.Handler))

	//v1 版本的路由
	v1 := router.Group("/api/v1")
	{
		v1.POST("/register", controller.RegisterHandler)
		// 登录
		v1.POST("/login", controller.LoginHandler)
		v1.POST("/refreshToken", controller.RefreshToken)
		v1.POST("/autoLogin", controller.AutoLogin)
		v1.POST("/addFriend", middleware.JWTAuthMiddleWare(), controller.AddFriend)
		v1.POST("/agreeFriend", middleware.JWTAuthMiddleWare(), controller.AgreeFriend)
		v1.GET("/getFriendList", middleware.JWTAuthMiddleWare(), controller.GetFriendList)
		v1.GET("/getSelfInfo", middleware.JWTAuthMiddleWare(), controller.GetSelfInfo)
		v1.GET("/getUserInfo/:id", middleware.JWTAuthMiddleWare(), controller.GetUserInfo)
		v1.GET("/community", controller.CommunityHandler)
		v1.GET("/community/:id", controller.CommunityDetailHandler)
		v1.GET("/addBlog",  middleware.JWTAuthMiddleWare(), controller.CreateBlogHandler)
		v1.GET("/blog/:id", controller.GetBlogDetailHandler)
		v1.GET("/bloglist", controller.GetBlogListHandler)
		// 最新或者最热列表
		v1.GET("/blogHot", controller.GetHotBlogListHandler)
		v1.POST("/like/", middleware.JWTAuthMiddleWare(), controller.BlogLikeHandler)
		v1.GET("/ping", middleware.JWTAuthMiddleWare(), func(context *gin.Context) {
			// 这里post man 模拟的 将token auth-token
			zap.L().Debug("ping", zap.String("ping-username", context.GetString("username")))
			controller.ResponseSuccess(context, "pong")
		})
		v1.GET("/ws/:token", ws.WS)
	}
	// 注册pprof 相关路由
	pprof.Register(router)

	return router
}
