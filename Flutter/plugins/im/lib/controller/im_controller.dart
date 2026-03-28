import 'dart:convert';

import 'package:im/im.dart';
import 'package:im/ws/ws.dart';

import '../config/enum.dart';
import '../config/im_key.dart';
import '../model/im_message.dart';
import '../protocol/common.pbenum.dart';
import '../protocol/msg.pb.dart';
import '../protocol/user.pb.dart';
import '../util/event_bus.dart';
import '../util/message_util.dart';
import '../ws/ws_util.dart';

class IMController {
  static final IMController _instance = IMController._internal();
  factory IMController() => _instance;
  IMController._internal();

  String userId = '';

  addListener() {
    EventBus().addListener(IMKey.eventWebSocketState, webSocketState);
    EventBus().addListener(MessageUtil.createMessageKey(Module.IdMsg.value, Msg.IdPushMsg.value), pushMsg);
  }

  removeListener () {
    EventBus().removeListener(IMKey.eventWebSocketState, webSocketState);
    EventBus().removeListener(MessageUtil.createMessageKey(Module.IdMsg.value, Msg.IdPushMsg.value), pushMsg);
  }

  webSocketState(arg) {
    IM().log("eventWebSocketState=======$arg");
    if (arg == WSStatus.open) {
      GetInfoReq msgReq = GetInfoReq.create();
      GetInfoResp resp;
      WS().send(Module.IdUser.value, User.IdGetInfoReq.value, msgReq, (data) {
        resp = GetInfoResp.fromBuffer(data);
        userId = resp.userId;
        IM().log("获取信息成功：roomId:$resp ");
      }, onError: (code) {
        IM().log("获取信息失败");
      });
    } else if (arg == WSStatus.close) {

    } else if (arg == WSStatus.error) {

    }
  }

  void sendMessage(IMMessage message) {
    SendMsgReq msgReq = SendMsgReq.create();
    msgReq.sendId = userId;
    msgReq.content = message.content != null ? jsonEncode(message.content) : "";
    msgReq.targetId = message.targetId ?? '';
    msgReq.extend = message.extend ?? "";
    msgReq.messageType = message.messageType != null ? message.messageType!.index : 0;
    SendMsgResp resp;
    WS().send(Module.IdMsg.value, Msg.IdSendMsgReq.value, msgReq, (data) {
      resp = SendMsgResp.fromBuffer(data);
      IM().log("消息发送成功：roomId:$resp ");
    }, onError: (code) {
      IM().log("消息发送失败");
    });
  }

  //收到offer
  void pushMsg(arg) {
    PushMsg msg = PushMsg.fromBuffer(arg);
    IM().log("im===pushMsg======$msg ");
    Map<String, dynamic> content = jsonDecode(msg.content);
    Map<String, dynamic> result = {
      "messageType": msg.messageType,
      "sendId": msg.sendId,
      "targetId": msg.targetId,
      "sendTime": msg.time,
      "messageId": msg.messageId,
      "content": content,
      "extend": msg.extend,
    };
    switch(IMMessageType.values[msg.messageType]) {
      case IMMessageType.text:
        var message = IMTextMessage.fromJson(Map<String, dynamic>.from(result));
        IM().engine?.onMessageReceived?.call(message);
        break;
      case IMMessageType.unknown:
        // TODO: Handle this case.
        break;
      case IMMessageType.custom:
        // TODO: Handle this case.
        break;
      case IMMessageType.voice:
        // TODO: Handle this case.
        break;
      case IMMessageType.image:
        // TODO: Handle this case.
        break;
      case IMMessageType.file:
        // TODO: Handle this case.
        break;
      case IMMessageType.sight:
        // TODO: Handle this case.
        break;
      case IMMessageType.gif:
        // TODO: Handle this case.
        break;
      case IMMessageType.recall:
        // TODO: Handle this case.
        break;
      case IMMessageType.reference:
        // TODO: Handle this case.
        break;
      case IMMessageType.command:
        // TODO: Handle this case.
        break;
      case IMMessageType.commandNotification:
        // TODO: Handle this case.
        break;
      case IMMessageType.location:
        // TODO: Handle this case.
        break;
      case IMMessageType.userCustom:
        // TODO: Handle this case.
        break;
    }

  }
}