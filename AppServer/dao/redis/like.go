package redis

import (
	"strconv"

	"github.com/go-redis/redis"

	"go.uber.org/zap"
)

func getRedisKeyForLikeUserSet(blogId string) string {
   key := KeyBlogLikeZetPrefix + blogId
   zap.L().Debug("getRedisKeyForLikeUserSet", zap.String("setKey", key))
   return key
}

// CheckLike 判断之前有没有投过票 true 代表之前 投过 false 代表之前没有投过
func CheckLike(blogId string, userId int) (int, bool) {
   like := rdb.ZScore(getRedisKeyForLikeUserSet(blogId), strconv.Itoa(int(userId)))
   result, err := like.Result()
   if err != nil {
      zap.L().Error("checkLike error", zap.Error(err))
      return 0, false
   }
   zap.L().Info("checkLike val", zap.Float64(strconv.Itoa(int(userId)), like.Val()))
   return int(result), true
}

// DoLike 点赞 或者点踩 记录这个用户对这个帖子的行为
func DoLike(blogId string, userId int, direction int) error {
	pipeLine := rdb.TxPipeline()
   value := redis.Z{
      Score:  float64(direction),
      Member: strconv.Itoa(int(userId)),
   }
   pipeLine.ZAdd(getRedisKeyForLikeUserSet(blogId), value)
   pipeLine.ZIncrBy(KeyLikeNumberZSet, float64(direction), blogId)
   _, err := pipeLine.Exec()
   if err != nil {
      zap.L().Error("doLike error", zap.Error(err))
      return err
   }
   return nil
}

// AddLike 用户对帖子点赞之后 要去更新该帖子的 点赞数量
func AddLike(blogId string, direction int) error {
   _, err := rdb.ZIncrBy(KeyLikeNumberZSet, float64(direction), blogId).Result()
   if err != nil {
      zap.L().Error("AddLike error", zap.Error(err))
      return err
   }
   return nil
}

// AddBlog 每次发表帖子成功 都去 zset里面 新增一条记录
func AddBlog(blogId string) error {
	_, err := rdb.ZAdd(KeyLikeNumberZSet, redis.Z{
	   Score:  0,
	   Member: blogId,
	}).Result()
	if err != nil {
	   zap.L().Error("AddPost", zap.Error(err))
	   return err
	}
	return nil
 }

 //  按照点赞数 降序排列
func GetBlogIdsByScore(pageSize int, pageNum int) (ids []string, err error) {
	start := (pageNum - 1) * pageSize
	stop := start + pageSize - 1
	ids, err = rdb.ZRevRange(KeyLikeNumberZSet, int64(start), int64(stop)).Result()
	if err != nil {
	   zap.L().Error("GetPostIdsByScore", zap.Error(err))
	   return nil, err
	}
	return ids, err
 }
