package mysql

import (
	"database/sql"
	"strings"
	"water/models"

	"github.com/jmoiron/sqlx"
	"go.uber.org/zap"
)

func InsertBlog(blog *models.Blog) error {
	sqlStr := `insert into blog(blog_id,title,content,author_id,community_id) values(?,?,?,?,?)`
	_, err := db.Exec(sqlStr, blog.Id, blog.Title, blog.Content, blog.AuthorId, blog.CommunityId)
	if err != nil {
		zap.L().Error("InsertPost dn error", zap.Error(err))
		return err
	 }
	 return nil
}

func GetBolgDetail(id string) (blog *models.Blog, err error) {
	blog = new(models.Blog)
   	sqlStr := "select post_id,title,content,author_id,community_id,create_time,update_time from post where post_id=?"
	err = db.Get(blog, sqlStr, id)
	if err != nil {
		// 空数据的时候 不算错误 只是没有板块而已
		if err == sql.ErrNoRows {
			zap.L().Warn("no community ")
			err = nil
		}
	}
	return blog, err
}

func GetBlogList(offset int, pageSize int) (posts []*models.Blog, err error) {
	zap.L().Info("GetPostList", zap.Int("offset", offset), zap.Int("pageSize", pageSize))
	sqlStr := "select post_id,title,content,author_id,community_id,create_time,update_time from post limit ?,?"
	posts = make([]*models.Blog, 0, pageSize)
	err = db.Select(&posts, sqlStr, offset, pageSize)
	if err != nil {
	   return nil, err
	}
	return posts, err
 }

 func GetBlogListByIds(ids []string) (blogList []*models.Blog, err error) {
	//FIND_IN_SET 按照给定的顺序 来返回结果集
	sqlStr := "select post_id,title,content,author_id,community_id,create_time,update_time" +
	   " from post where post_id in (?) order by FIND_IN_SET(post_id,?)"
	query, args, err := sqlx.In(sqlStr, ids, strings.Join(ids, ","))
	if err != nil {
	   return nil, err
	}
	query = db.Rebind(query)
	err = db.Select(&blogList, query, args...)
	if err != nil {
	   zap.L().Error("GetPostListByIds", zap.Error(err))
	   return nil, err
	}
	return blogList, nil
 }