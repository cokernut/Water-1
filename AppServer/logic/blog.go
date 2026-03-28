package logic

import (
	"errors"
	"water/dao/mysql"
	"water/dao/redis"
	"water/models"
	"water/pkg/snowflake"

	"go.uber.org/zap"
)

var ErrAleadyLike = errors.New("不能重复点赞")
var ErrAleadyUnLike = errors.New("不能重复点踩")

func CreateBlog(blog *models.Blog) (blogId string, err error) {
	// 雪花算法 生成帖子id
	blog.Id = snowflake.GenBase32Id()
	zap.L().Debug("createPostLogic", zap.String("postId", blog.Id))
	err = mysql.InsertBlog(blog)
	if err != nil {
		return "failed", err
	}
	// 去点赞数量的 zset 新增一条记录
	err = redis.AddBlog(blog.Id)
	if err != nil {
		return "", err
	}
	//发表帖子成功时 要把帖子id 回给 请求方
	return blog.Id, nil
}

func GetBolgDetail(id string) (apiBlogDetail *models.ApiBlogDetail, err error) {
	//先查帖子实体
	blog, err := mysql.GetBolgDetail(id)
	//再查 作者 名称
	username, err := mysql.GetUserNameById(blog.AuthorId)
	if err != nil {
		zap.L().Warn("no author ")
		err = nil
	}
	//再查板块实体
	community, err := GetCommunityById(blog.CommunityId)
	if err != nil {
		zap.L().Warn("no community ")
		err = nil
	}
	apiBlogDetail = new(models.ApiBlogDetail)
	apiBlogDetail.AuthorName = username

	apiBlogDetail.Community = community
	apiBlogDetail.Blog = blog

	return apiBlogDetail, err
}

func GetBlogList(pageSize int, pageNum int) (apiBlogDetailList []*models.ApiBlogDetail, err error) {
	var offset int
	offset = pageSize * (pageNum - 1)
	blogList, err := mysql.GetBlogList(offset, pageSize)
	if err != nil {
		return nil, err
	}
	apiBlogDetailList = make([]*models.ApiBlogDetail, 0, 2)
	for _, blog := range blogList {
		//再查 作者 名称
		username, err := mysql.GetUserNameById(blog.AuthorId)
		if err != nil {
			zap.L().Warn("no author ")
			err = nil
			return nil, err
		}
		//再查板块实体
		community, err := GetCommunityById(blog.CommunityId)
		if err != nil {
			zap.L().Warn("no community ")
			err = nil
			return nil, err
		}
		apiPostDetail := new(models.ApiBlogDetail)
		apiPostDetail.AuthorName = username
		apiPostDetail.Community = community
		apiPostDetail.Blog = blog
		apiBlogDetailList = append(apiBlogDetailList, apiPostDetail)
	}
	return apiBlogDetailList, nil
}

func GetHotBlogList(params *models.ParamListData) (apiBlogDetailList []*models.ApiBlogDetail, err error) {
	// 最热
	if params.Order == models.OrderByHot {
		// 先去redis 里面取 最新的数据
		ids, err := redis.GetBlogIdsByScore(params.PageSize, params.PageNum)
		if err != nil {
			return nil, err
		}
		postLists, err := mysql.GetBlogListByIds(ids)
		if err != nil {
			return nil, err
		}
		return rangeInitApiPostDetail(postLists)

	} else if params.Order == models.OrderByTime {
		//最新
		return GetBlogList(params.PageSize, params.PageNum)
	}
	return nil, nil
}

func rangeInitApiPostDetail(posts []*models.Blog) (apiPostDetailList []*models.ApiBlogDetail, err error) {
	for _, blog := range posts {
		//再查 作者 名称
		username, err := mysql.GetUserNameById(blog.AuthorId)
		if err != nil {
			zap.L().Warn("no author ")
			err = nil
			return nil, err
		}
		//再查板块实体
		community, err := GetCommunityById(blog.CommunityId)
		if err != nil {
			zap.L().Warn("no community ")
			err = nil
			return nil, err
		}
		apiPostDetail := new(models.ApiBlogDetail)
		apiPostDetail.AuthorName = username
		apiPostDetail.Community = community
		apiPostDetail.Blog = blog
		apiPostDetailList = append(apiPostDetailList, apiPostDetail)
	}
	return apiPostDetailList, nil
}

func BlogLike(postData *models.ParamLikeData, userId int) error {
	// 查询之前有没有点过赞
	direction, flag := redis.CheckLike(postData.BlogId, userId)

	if flag {
		// 如果之前点过赞 则要判断 这次是否是重复点赞
		if direction == postData.Direction && direction == models.DirectionLike {
			return ErrAleadyLike
		}
		// 如果之前点过赞 则要判断 这次是否是重复 点踩
		if direction == postData.Direction && direction == models.DirectionUnLike {
			return ErrAleadyUnLike
		}
	}

	err := redis.DoLike(postData.BlogId, userId, postData.Direction)
	if err != nil {
		return err
	}

	err = redis.AddLike(postData.BlogId, postData.Direction)
	if err != nil {
		return err
	}
	return nil
}
