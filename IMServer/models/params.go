package models

//定义请求的参数结构体

type ParamRegister struct {
	UserName string `json:"userName" binding:"required"`
}

type ParamGetToken struct {
	UserId string `json:"userId" binding:"required"`
}

const (
	DirectionLike   = 1
	DirectionUnLike = -1
	// 按照帖子时间排序
	OrderByTime = "time"
	// 按照点赞数量排序
	OrderByHot = "hot"
)

type ParamLikeData struct {
	// 帖子id
	BlogId int32 `json:"blogId,string" binding:"required"`
	// 1 点赞 -1 点踩 oneof 是限制这个值只能为多少
	Direction int32 `json:"direction,string" binding:"required,oneof=1 -1"`
}

type ParamListData struct {
	PageSize int32  `form:"pageSize" binding:"required"`
	PageNum  int32  `form:"pageNum" binding:"required"`
	Order    string `form:"order" binding:"required,oneof=time hot"`
}
