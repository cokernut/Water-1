
class ApiConfig{
  static const String code = 'code';
  static const String msg = 'msg';
  static const String reqUid = 'reqUid';
  static const String data = 'data';

  //正确码
  static const int httpSuccess = 1000;

  //错误码
  static const int error = 1;
  static const int errorAtLogout = 3400; //用户正在注销
  static const int errorSystemLogout = 1110; //禁止用户访问

  ///
  /// 状态定义
  ///
  // 是否填写了附加信息,0未填写，1已填写，未填写不能进入首页
  static const int infoWriteNo = 0;
  static const int infoWriteYes = 1;

  // 头像是否审核通过,0未审核,1审核通过,2审核不通过
  static const int avatarReviewNone = 0;
  static const int avatarReviewPass = 1;
  static const int avatarReviewFail = 2;

  // 发消息前检测 (是否够金币/黑名单等)) 是否通过： 0 通过 1 金币不够 2黑名单
  static const int sendMessageCheckPass = 0;
  static const int sendMessageCheckNoGold = 1;
  static const int avatarReviewBlacklist = 2;
}

