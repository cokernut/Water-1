///
//  Generated code. Do not modify.
//  source: msg.proto
//
// @dart = 2.12
// ignore_for_file: annotate_overrides,camel_case_types,constant_identifier_names,directives_ordering,library_prefixes,non_constant_identifier_names,prefer_final_fields,return_of_invalid_type,unnecessary_const,unnecessary_import,unnecessary_this,unused_import,unused_shown_name

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

export 'msg.pbenum.dart';

class SendMsgReq extends $pb.GeneratedMessage {
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(const $core.bool.fromEnvironment('protobuf.omit_message_names') ? '' : 'SendMsgReq', createEmptyInstance: create)
    ..aOS(1, const $core.bool.fromEnvironment('protobuf.omit_field_names') ? '' : 'sendId', protoName: 'sendId')
    ..aOS(2, const $core.bool.fromEnvironment('protobuf.omit_field_names') ? '' : 'targetId', protoName: 'targetId')
    ..a<$core.int>(3, const $core.bool.fromEnvironment('protobuf.omit_field_names') ? '' : 'messageType', $pb.PbFieldType.O3, protoName: 'messageType')
    ..aOS(4, const $core.bool.fromEnvironment('protobuf.omit_field_names') ? '' : 'content')
    ..aOS(5, const $core.bool.fromEnvironment('protobuf.omit_field_names') ? '' : 'extend')
    ..hasRequiredFields = false
  ;

  SendMsgReq._() : super();
  factory SendMsgReq({
    $core.String? sendId,
    $core.String? targetId,
    $core.int? messageType,
    $core.String? content,
    $core.String? extend,
  }) {
    final _result = create();
    if (sendId != null) {
      _result.sendId = sendId;
    }
    if (targetId != null) {
      _result.targetId = targetId;
    }
    if (messageType != null) {
      _result.messageType = messageType;
    }
    if (content != null) {
      _result.content = content;
    }
    if (extend != null) {
      _result.extend = extend;
    }
    return _result;
  }
  factory SendMsgReq.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory SendMsgReq.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  SendMsgReq clone() => SendMsgReq()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  SendMsgReq copyWith(void Function(SendMsgReq) updates) => super.copyWith((message) => updates(message as SendMsgReq)) as SendMsgReq; // ignore: deprecated_member_use
  $pb.BuilderInfo get info_ => _i;
  @$core.pragma('dart2js:noInline')
  static SendMsgReq create() => SendMsgReq._();
  SendMsgReq createEmptyInstance() => create();
  static $pb.PbList<SendMsgReq> createRepeated() => $pb.PbList<SendMsgReq>();
  @$core.pragma('dart2js:noInline')
  static SendMsgReq getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<SendMsgReq>(create);
  static SendMsgReq? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get sendId => $_getSZ(0);
  @$pb.TagNumber(1)
  set sendId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasSendId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSendId() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get targetId => $_getSZ(1);
  @$pb.TagNumber(2)
  set targetId($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasTargetId() => $_has(1);
  @$pb.TagNumber(2)
  void clearTargetId() => clearField(2);

  @$pb.TagNumber(3)
  $core.int get messageType => $_getIZ(2);
  @$pb.TagNumber(3)
  set messageType($core.int v) { $_setSignedInt32(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasMessageType() => $_has(2);
  @$pb.TagNumber(3)
  void clearMessageType() => clearField(3);

  @$pb.TagNumber(4)
  $core.String get content => $_getSZ(3);
  @$pb.TagNumber(4)
  set content($core.String v) { $_setString(3, v); }
  @$pb.TagNumber(4)
  $core.bool hasContent() => $_has(3);
  @$pb.TagNumber(4)
  void clearContent() => clearField(4);

  @$pb.TagNumber(5)
  $core.String get extend => $_getSZ(4);
  @$pb.TagNumber(5)
  set extend($core.String v) { $_setString(4, v); }
  @$pb.TagNumber(5)
  $core.bool hasExtend() => $_has(4);
  @$pb.TagNumber(5)
  void clearExtend() => clearField(5);
}

class SendMsgResp extends $pb.GeneratedMessage {
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(const $core.bool.fromEnvironment('protobuf.omit_message_names') ? '' : 'SendMsgResp', createEmptyInstance: create)
    ..aOS(1, const $core.bool.fromEnvironment('protobuf.omit_field_names') ? '' : 'messageId', protoName: 'messageId')
    ..hasRequiredFields = false
  ;

  SendMsgResp._() : super();
  factory SendMsgResp({
    $core.String? messageId,
  }) {
    final _result = create();
    if (messageId != null) {
      _result.messageId = messageId;
    }
    return _result;
  }
  factory SendMsgResp.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory SendMsgResp.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  SendMsgResp clone() => SendMsgResp()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  SendMsgResp copyWith(void Function(SendMsgResp) updates) => super.copyWith((message) => updates(message as SendMsgResp)) as SendMsgResp; // ignore: deprecated_member_use
  $pb.BuilderInfo get info_ => _i;
  @$core.pragma('dart2js:noInline')
  static SendMsgResp create() => SendMsgResp._();
  SendMsgResp createEmptyInstance() => create();
  static $pb.PbList<SendMsgResp> createRepeated() => $pb.PbList<SendMsgResp>();
  @$core.pragma('dart2js:noInline')
  static SendMsgResp getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<SendMsgResp>(create);
  static SendMsgResp? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get messageId => $_getSZ(0);
  @$pb.TagNumber(1)
  set messageId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasMessageId() => $_has(0);
  @$pb.TagNumber(1)
  void clearMessageId() => clearField(1);
}

class PushMsg extends $pb.GeneratedMessage {
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(const $core.bool.fromEnvironment('protobuf.omit_message_names') ? '' : 'PushMsg', createEmptyInstance: create)
    ..aOS(1, const $core.bool.fromEnvironment('protobuf.omit_field_names') ? '' : 'sendId', protoName: 'sendId')
    ..aOS(2, const $core.bool.fromEnvironment('protobuf.omit_field_names') ? '' : 'targetId', protoName: 'targetId')
    ..aOS(3, const $core.bool.fromEnvironment('protobuf.omit_field_names') ? '' : 'messageId', protoName: 'messageId')
    ..a<$core.int>(4, const $core.bool.fromEnvironment('protobuf.omit_field_names') ? '' : 'messageType', $pb.PbFieldType.O3, protoName: 'messageType')
    ..aOS(5, const $core.bool.fromEnvironment('protobuf.omit_field_names') ? '' : 'content')
    ..aOS(6, const $core.bool.fromEnvironment('protobuf.omit_field_names') ? '' : 'extend')
    ..aOS(7, const $core.bool.fromEnvironment('protobuf.omit_field_names') ? '' : 'time')
    ..hasRequiredFields = false
  ;

  PushMsg._() : super();
  factory PushMsg({
    $core.String? sendId,
    $core.String? targetId,
    $core.String? messageId,
    $core.int? messageType,
    $core.String? content,
    $core.String? extend,
    $core.String? time,
  }) {
    final _result = create();
    if (sendId != null) {
      _result.sendId = sendId;
    }
    if (targetId != null) {
      _result.targetId = targetId;
    }
    if (messageId != null) {
      _result.messageId = messageId;
    }
    if (messageType != null) {
      _result.messageType = messageType;
    }
    if (content != null) {
      _result.content = content;
    }
    if (extend != null) {
      _result.extend = extend;
    }
    if (time != null) {
      _result.time = time;
    }
    return _result;
  }
  factory PushMsg.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory PushMsg.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  PushMsg clone() => PushMsg()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  PushMsg copyWith(void Function(PushMsg) updates) => super.copyWith((message) => updates(message as PushMsg)) as PushMsg; // ignore: deprecated_member_use
  $pb.BuilderInfo get info_ => _i;
  @$core.pragma('dart2js:noInline')
  static PushMsg create() => PushMsg._();
  PushMsg createEmptyInstance() => create();
  static $pb.PbList<PushMsg> createRepeated() => $pb.PbList<PushMsg>();
  @$core.pragma('dart2js:noInline')
  static PushMsg getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PushMsg>(create);
  static PushMsg? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get sendId => $_getSZ(0);
  @$pb.TagNumber(1)
  set sendId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasSendId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSendId() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get targetId => $_getSZ(1);
  @$pb.TagNumber(2)
  set targetId($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasTargetId() => $_has(1);
  @$pb.TagNumber(2)
  void clearTargetId() => clearField(2);

  @$pb.TagNumber(3)
  $core.String get messageId => $_getSZ(2);
  @$pb.TagNumber(3)
  set messageId($core.String v) { $_setString(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasMessageId() => $_has(2);
  @$pb.TagNumber(3)
  void clearMessageId() => clearField(3);

  @$pb.TagNumber(4)
  $core.int get messageType => $_getIZ(3);
  @$pb.TagNumber(4)
  set messageType($core.int v) { $_setSignedInt32(3, v); }
  @$pb.TagNumber(4)
  $core.bool hasMessageType() => $_has(3);
  @$pb.TagNumber(4)
  void clearMessageType() => clearField(4);

  @$pb.TagNumber(5)
  $core.String get content => $_getSZ(4);
  @$pb.TagNumber(5)
  set content($core.String v) { $_setString(4, v); }
  @$pb.TagNumber(5)
  $core.bool hasContent() => $_has(4);
  @$pb.TagNumber(5)
  void clearContent() => clearField(5);

  @$pb.TagNumber(6)
  $core.String get extend => $_getSZ(5);
  @$pb.TagNumber(6)
  set extend($core.String v) { $_setString(5, v); }
  @$pb.TagNumber(6)
  $core.bool hasExtend() => $_has(5);
  @$pb.TagNumber(6)
  void clearExtend() => clearField(6);

  @$pb.TagNumber(7)
  $core.String get time => $_getSZ(6);
  @$pb.TagNumber(7)
  set time($core.String v) { $_setString(6, v); }
  @$pb.TagNumber(7)
  $core.bool hasTime() => $_has(6);
  @$pb.TagNumber(7)
  void clearTime() => clearField(7);
}

