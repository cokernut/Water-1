package controller

import (
	"errors"
	"strconv"
	"water/logic"
	"water/models"

	"github.com/gin-gonic/gin"
	"github.com/go-playground/validator/v10"
	"go.uber.org/zap"
)

func CreateBlogHandler(c *gin.Context) {
	// 获取参数和参数校验
	p := new(models.Blog)
	// 这里只能校验下 是否是标准的json格式 之类的 比较简单
	if err := c.ShouldBindJSON(p); err != nil {
		zap.L().Error("CreateBlogHandler with invalid param", zap.Error(err))
		// 因为有的错误 比如json格式不对的错误 是不属于validator错误的 自然无法翻译，所以这里要做类型判断
		errs, ok := err.(validator.ValidationErrors)
		if !ok {
			ResponseError(c, CodeInvalidParam)
		} else {
			ResponseErrorWithMsg(c, CodeInvalidParam, removeTopStruct(errs.Translate(trans)))
		}
		return
	}
	// 取不到userId 则提示需要登录
	authorId, err := GetCurrentUserId(c)
	if err != nil {
		ResponseError(c, CodeNoLogin)
		return
	}
	p.AuthorId = authorId
	msg, err := logic.CreateBlog(p)
	zap.L().Info("CreateBlogHandlerSuccess", zap.String("blogId", msg))
	if err != nil {
		ResponseError(c, CodeServerBusy)
		return
	}
	ResponseSuccess(c, msg)
	// 创建帖子
	// 返回响应
}

// 获取帖子详情
func GetBlogDetailHandler(c *gin.Context) {
	blogId := c.Param("id")
	data, err := logic.GetBolgDetail(blogId)
	if err != nil {
		zap.L().Error("GetBlogDetailHandler", zap.Error(err))
		ResponseError(c, CodeServerBusy)
		return
	}
	ResponseSuccess(c, data)
}

// 获取帖子列表
func GetBlogListHandler(c *gin.Context) {
	pageSizeStr := c.Query("pageSize")
	pageNumStr := c.Query("pageNum")
	pageSize, err := strconv.Atoi(pageSizeStr)
	if err != nil {
		ResponseError(c, CodeInvalidParam)
		return
	}

	pageNum, err := strconv.Atoi(pageNumStr)
	if err != nil {
		ResponseError(c, CodeInvalidParam)
		return
	}

	if pageNum < 1 {
		ResponseErrorWithMsg(c, CodeInvalidParam, "页码不可小于1")
		return
	}

	data, err := logic.GetBlogList(pageSize, pageNum)
	if err != nil {
		zap.L().Error("GetBlogDetailHandler", zap.Error(err))
		ResponseError(c, CodeServerBusy)
		return
	}
	ResponseSuccess(c, data)

}

// 获取帖子列表
func GetHotBlogListHandler(c *gin.Context) {
// 获取参数和参数校验
p := new(models.ParamListData)
// 校验下参数
if err := c.ShouldBindQuery(p); err != nil {
   zap.L().Error("GetHotBlogListHandler with invalid param", zap.Error(err))
   errs, ok := err.(validator.ValidationErrors)
   if !ok {
	  ResponseError(c, CodeInvalidParam)
   } else {
	  ResponseErrorWithMsg(c, CodeInvalidParam, removeTopStruct(errs.Translate(trans)))
   }
   return
}

apiList, err := logic.GetHotBlogList(p)
if err != nil {
   return
}
ResponseSuccess(c, apiList)

}

// 点赞 点踩
func BlogLikeHandler(c *gin.Context) {

	p := new(models.ParamLikeData)

	if err := c.ShouldBindJSON(p); err != nil {
		zap.L().Error("BlogLikeHandler with invalid param", zap.Error(err))
		// 因为有的错误 比如json格式不对的错误 是不属于validator错误的 自然无法翻译，所以这里要做类型判断
		errs, ok := err.(validator.ValidationErrors)
		if !ok {
			ResponseError(c, CodeInvalidParam)
		} else {
			ResponseErrorWithMsg(c, CodeInvalidParam, removeTopStruct(errs.Translate(trans)))
		}
		return
	}
	id, err := GetCurrentUserId(c)
	if err != nil {
		ResponseError(c, CodeNoLogin)
		return
	}

	// 业务处理
	err = logic.BlogLike(p, id)
	if err != nil {
		// 可以把
		if errors.Is(err, logic.ErrAleadyLike) || errors.Is(err, logic.ErrAleadyUnLike) {
			ResponseErrorWithMsg(c, CodeInvalidParam, err.Error())
		} else {
			ResponseError(c, CodeServerBusy)
		}
		return
	}
	ResponseSuccess(c, "success")
}
