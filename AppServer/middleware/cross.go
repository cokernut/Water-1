package middleware

import (
	"net/http"

	"github.com/gin-gonic/gin"
)

func CrossMiddleware(allowOrigin string) func(context *gin.Context) {
	return func(context *gin.Context) {
		context.Writer.Header().Set("Access-Control-Allow-Origin", allowOrigin)
		context.Writer.Header().Set("Access-Control-Allow-Credentials", "true")
		context.Writer.Header().Set("Access-Control-Allow-Methods", "POST, OPTIONS, GET, PUT, DELETE")
		context.Writer.Header().Set("Access-Control-Allow-Headers", "Accept, Authorization, Content-Type, Content-Length, X-CSRF-Token, Token, session, Origin, Host, Connection, Accept-Encoding, Accept-Language, X-Requested-With")

		if context.Request.Method == http.MethodOptions {
			context.AbortWithStatus(http.StatusNoContent)
			return
		}

		context.Request.Header.Del("Origin")

		context.Next()
	}
}