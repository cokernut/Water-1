package models

import "time"

type Blog struct {
	Status      int     `json:"status" db:"status"`
	CommunityId string     `json:"community_id" db:"community_id" binding:"required"`
	// Id          int64     `json:"id,string" db:"blog_id"`
	Id          string     `json:"id" db:"blog_id"`
	AuthorId    int     `json:"author_id" db:"author_id"`
	Title       string    `json:"title" db:"title" binding:"required" `
	Content     string    `json:"content" db:"content" binding:"required" `
	CreateTime  time.Time `json:"create_time" db:"create_time"`
}


type ApiBlogDetail struct {
	AuthorName string `json:"author_name"`
	*Community `json:"_community"`
	*Blog     `json:"_blog"`
 }
