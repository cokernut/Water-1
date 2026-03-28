import '../config/enum.dart';

class IMMessage {
  String? sendId;
  String? targetId;
  String? messageId;
  Map<String, dynamic>? content;
  String? extend;
  String? sendTime;
  /// 消息的类型
  IMMessageType? messageType;

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = <String, dynamic>{};
    json['messageType'] = messageType?.index;
    json['sendId'] = sendId;
    json['targetId'] = targetId;
    json['messageId'] = messageId;
    json['content'] = content;
    json['extend'] = extend;
    json['sendTime'] = sendTime;
    return json;
  }

  IMMessage.fromJson(Map<String, dynamic> json) {
    messageType = json['messageType'] == null ? null : IMMessageType.values[json['messageType']];
    sendId = json['sendId'];
    targetId = json['targetId'];
    messageId = json['messageId'];
    content = json['content'];
    extend = json['extend'];
    sendTime = json['sendTime'];
  }
}

class IMTextMessage extends IMMessage {

  /// 文本内容
  String? text;

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = super.toJson();
    json['content'] = {"text": text};
    return json;
  }

  IMTextMessage.fromJson(Map<String, dynamic> json) : super.fromJson(json) {
    text = json['content']['text'];
  }
}