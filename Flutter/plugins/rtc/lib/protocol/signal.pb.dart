///
//  Generated code. Do not modify.
//  source: signal.proto
//
// @dart = 2.12
// ignore_for_file: annotate_overrides,camel_case_types,constant_identifier_names,directives_ordering,library_prefixes,non_constant_identifier_names,prefer_final_fields,return_of_invalid_type,unnecessary_const,unnecessary_import,unnecessary_this,unused_import,unused_shown_name

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

import 'signal.pbenum.dart';

export 'signal.pbenum.dart';

class CreateReq extends $pb.GeneratedMessage {
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(const $core.bool.fromEnvironment('protobuf.omit_message_names') ? '' : 'CreateReq', createEmptyInstance: create)
    ..aOS(1, const $core.bool.fromEnvironment('protobuf.omit_field_names') ? '' : 'offer')
    ..aOS(2, const $core.bool.fromEnvironment('protobuf.omit_field_names') ? '' : 'joinConfig', protoName: 'joinConfig')
    ..hasRequiredFields = false
  ;

  CreateReq._() : super();
  factory CreateReq({
    $core.String? offer,
    $core.String? joinConfig,
  }) {
    final _result = create();
    if (offer != null) {
      _result.offer = offer;
    }
    if (joinConfig != null) {
      _result.joinConfig = joinConfig;
    }
    return _result;
  }
  factory CreateReq.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory CreateReq.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  CreateReq clone() => CreateReq()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  CreateReq copyWith(void Function(CreateReq) updates) => super.copyWith((message) => updates(message as CreateReq)) as CreateReq; // ignore: deprecated_member_use
  $pb.BuilderInfo get info_ => _i;
  @$core.pragma('dart2js:noInline')
  static CreateReq create() => CreateReq._();
  CreateReq createEmptyInstance() => create();
  static $pb.PbList<CreateReq> createRepeated() => $pb.PbList<CreateReq>();
  @$core.pragma('dart2js:noInline')
  static CreateReq getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<CreateReq>(create);
  static CreateReq? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get offer => $_getSZ(0);
  @$pb.TagNumber(1)
  set offer($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasOffer() => $_has(0);
  @$pb.TagNumber(1)
  void clearOffer() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get joinConfig => $_getSZ(1);
  @$pb.TagNumber(2)
  set joinConfig($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasJoinConfig() => $_has(1);
  @$pb.TagNumber(2)
  void clearJoinConfig() => clearField(2);
}

class CreateResp extends $pb.GeneratedMessage {
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(const $core.bool.fromEnvironment('protobuf.omit_message_names') ? '' : 'CreateResp', createEmptyInstance: create)
    ..e<SignalResult>(1, const $core.bool.fromEnvironment('protobuf.omit_field_names') ? '' : 'result', $pb.PbFieldType.OE, defaultOrMaker: SignalResult.Fail, valueOf: SignalResult.valueOf, enumValues: SignalResult.values)
    ..aOS(2, const $core.bool.fromEnvironment('protobuf.omit_field_names') ? '' : 'roomId', protoName: 'roomId')
    ..hasRequiredFields = false
  ;

  CreateResp._() : super();
  factory CreateResp({
    SignalResult? result,
    $core.String? roomId,
  }) {
    final _result = create();
    if (result != null) {
      _result.result = result;
    }
    if (roomId != null) {
      _result.roomId = roomId;
    }
    return _result;
  }
  factory CreateResp.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory CreateResp.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  CreateResp clone() => CreateResp()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  CreateResp copyWith(void Function(CreateResp) updates) => super.copyWith((message) => updates(message as CreateResp)) as CreateResp; // ignore: deprecated_member_use
  $pb.BuilderInfo get info_ => _i;
  @$core.pragma('dart2js:noInline')
  static CreateResp create() => CreateResp._();
  CreateResp createEmptyInstance() => create();
  static $pb.PbList<CreateResp> createRepeated() => $pb.PbList<CreateResp>();
  @$core.pragma('dart2js:noInline')
  static CreateResp getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<CreateResp>(create);
  static CreateResp? _defaultInstance;

  @$pb.TagNumber(1)
  SignalResult get result => $_getN(0);
  @$pb.TagNumber(1)
  set result(SignalResult v) { setField(1, v); }
  @$pb.TagNumber(1)
  $core.bool hasResult() => $_has(0);
  @$pb.TagNumber(1)
  void clearResult() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get roomId => $_getSZ(1);
  @$pb.TagNumber(2)
  set roomId($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasRoomId() => $_has(1);
  @$pb.TagNumber(2)
  void clearRoomId() => clearField(2);
}

class JoinReq extends $pb.GeneratedMessage {
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(const $core.bool.fromEnvironment('protobuf.omit_message_names') ? '' : 'JoinReq', createEmptyInstance: create)
    ..aOS(1, const $core.bool.fromEnvironment('protobuf.omit_field_names') ? '' : 'roomId', protoName: 'roomId')
    ..aOS(2, const $core.bool.fromEnvironment('protobuf.omit_field_names') ? '' : 'userId', protoName: 'userId')
    ..aOS(3, const $core.bool.fromEnvironment('protobuf.omit_field_names') ? '' : 'offer')
    ..aOS(4, const $core.bool.fromEnvironment('protobuf.omit_field_names') ? '' : 'joinConfig', protoName: 'joinConfig')
    ..hasRequiredFields = false
  ;

  JoinReq._() : super();
  factory JoinReq({
    $core.String? roomId,
    $core.String? userId,
    $core.String? offer,
    $core.String? joinConfig,
  }) {
    final _result = create();
    if (roomId != null) {
      _result.roomId = roomId;
    }
    if (userId != null) {
      _result.userId = userId;
    }
    if (offer != null) {
      _result.offer = offer;
    }
    if (joinConfig != null) {
      _result.joinConfig = joinConfig;
    }
    return _result;
  }
  factory JoinReq.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory JoinReq.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  JoinReq clone() => JoinReq()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  JoinReq copyWith(void Function(JoinReq) updates) => super.copyWith((message) => updates(message as JoinReq)) as JoinReq; // ignore: deprecated_member_use
  $pb.BuilderInfo get info_ => _i;
  @$core.pragma('dart2js:noInline')
  static JoinReq create() => JoinReq._();
  JoinReq createEmptyInstance() => create();
  static $pb.PbList<JoinReq> createRepeated() => $pb.PbList<JoinReq>();
  @$core.pragma('dart2js:noInline')
  static JoinReq getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<JoinReq>(create);
  static JoinReq? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get roomId => $_getSZ(0);
  @$pb.TagNumber(1)
  set roomId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasRoomId() => $_has(0);
  @$pb.TagNumber(1)
  void clearRoomId() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get userId => $_getSZ(1);
  @$pb.TagNumber(2)
  set userId($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasUserId() => $_has(1);
  @$pb.TagNumber(2)
  void clearUserId() => clearField(2);

  @$pb.TagNumber(3)
  $core.String get offer => $_getSZ(2);
  @$pb.TagNumber(3)
  set offer($core.String v) { $_setString(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasOffer() => $_has(2);
  @$pb.TagNumber(3)
  void clearOffer() => clearField(3);

  @$pb.TagNumber(4)
  $core.String get joinConfig => $_getSZ(3);
  @$pb.TagNumber(4)
  set joinConfig($core.String v) { $_setString(3, v); }
  @$pb.TagNumber(4)
  $core.bool hasJoinConfig() => $_has(3);
  @$pb.TagNumber(4)
  void clearJoinConfig() => clearField(4);
}

class JoinResp extends $pb.GeneratedMessage {
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(const $core.bool.fromEnvironment('protobuf.omit_message_names') ? '' : 'JoinResp', createEmptyInstance: create)
    ..e<SignalResult>(1, const $core.bool.fromEnvironment('protobuf.omit_field_names') ? '' : 'result', $pb.PbFieldType.OE, defaultOrMaker: SignalResult.Fail, valueOf: SignalResult.valueOf, enumValues: SignalResult.values)
    ..aOS(2, const $core.bool.fromEnvironment('protobuf.omit_field_names') ? '' : 'roomId', protoName: 'roomId')
    ..aOS(3, const $core.bool.fromEnvironment('protobuf.omit_field_names') ? '' : 'answer')
    ..hasRequiredFields = false
  ;

  JoinResp._() : super();
  factory JoinResp({
    SignalResult? result,
    $core.String? roomId,
    $core.String? answer,
  }) {
    final _result = create();
    if (result != null) {
      _result.result = result;
    }
    if (roomId != null) {
      _result.roomId = roomId;
    }
    if (answer != null) {
      _result.answer = answer;
    }
    return _result;
  }
  factory JoinResp.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory JoinResp.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  JoinResp clone() => JoinResp()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  JoinResp copyWith(void Function(JoinResp) updates) => super.copyWith((message) => updates(message as JoinResp)) as JoinResp; // ignore: deprecated_member_use
  $pb.BuilderInfo get info_ => _i;
  @$core.pragma('dart2js:noInline')
  static JoinResp create() => JoinResp._();
  JoinResp createEmptyInstance() => create();
  static $pb.PbList<JoinResp> createRepeated() => $pb.PbList<JoinResp>();
  @$core.pragma('dart2js:noInline')
  static JoinResp getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<JoinResp>(create);
  static JoinResp? _defaultInstance;

  @$pb.TagNumber(1)
  SignalResult get result => $_getN(0);
  @$pb.TagNumber(1)
  set result(SignalResult v) { setField(1, v); }
  @$pb.TagNumber(1)
  $core.bool hasResult() => $_has(0);
  @$pb.TagNumber(1)
  void clearResult() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get roomId => $_getSZ(1);
  @$pb.TagNumber(2)
  set roomId($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasRoomId() => $_has(1);
  @$pb.TagNumber(2)
  void clearRoomId() => clearField(2);

  @$pb.TagNumber(3)
  $core.String get answer => $_getSZ(2);
  @$pb.TagNumber(3)
  set answer($core.String v) { $_setString(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasAnswer() => $_has(2);
  @$pb.TagNumber(3)
  void clearAnswer() => clearField(3);
}

class LeaveReq extends $pb.GeneratedMessage {
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(const $core.bool.fromEnvironment('protobuf.omit_message_names') ? '' : 'LeaveReq', createEmptyInstance: create)
    ..aOS(2, const $core.bool.fromEnvironment('protobuf.omit_field_names') ? '' : 'roomId', protoName: 'roomId')
    ..hasRequiredFields = false
  ;

  LeaveReq._() : super();
  factory LeaveReq({
    $core.String? roomId,
  }) {
    final _result = create();
    if (roomId != null) {
      _result.roomId = roomId;
    }
    return _result;
  }
  factory LeaveReq.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory LeaveReq.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  LeaveReq clone() => LeaveReq()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  LeaveReq copyWith(void Function(LeaveReq) updates) => super.copyWith((message) => updates(message as LeaveReq)) as LeaveReq; // ignore: deprecated_member_use
  $pb.BuilderInfo get info_ => _i;
  @$core.pragma('dart2js:noInline')
  static LeaveReq create() => LeaveReq._();
  LeaveReq createEmptyInstance() => create();
  static $pb.PbList<LeaveReq> createRepeated() => $pb.PbList<LeaveReq>();
  @$core.pragma('dart2js:noInline')
  static LeaveReq getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<LeaveReq>(create);
  static LeaveReq? _defaultInstance;

  @$pb.TagNumber(2)
  $core.String get roomId => $_getSZ(0);
  @$pb.TagNumber(2)
  set roomId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(2)
  $core.bool hasRoomId() => $_has(0);
  @$pb.TagNumber(2)
  void clearRoomId() => clearField(2);
}

class LeaveResp extends $pb.GeneratedMessage {
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(const $core.bool.fromEnvironment('protobuf.omit_message_names') ? '' : 'LeaveResp', createEmptyInstance: create)
    ..e<SignalResult>(1, const $core.bool.fromEnvironment('protobuf.omit_field_names') ? '' : 'result', $pb.PbFieldType.OE, defaultOrMaker: SignalResult.Fail, valueOf: SignalResult.valueOf, enumValues: SignalResult.values)
    ..hasRequiredFields = false
  ;

  LeaveResp._() : super();
  factory LeaveResp({
    SignalResult? result,
  }) {
    final _result = create();
    if (result != null) {
      _result.result = result;
    }
    return _result;
  }
  factory LeaveResp.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory LeaveResp.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  LeaveResp clone() => LeaveResp()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  LeaveResp copyWith(void Function(LeaveResp) updates) => super.copyWith((message) => updates(message as LeaveResp)) as LeaveResp; // ignore: deprecated_member_use
  $pb.BuilderInfo get info_ => _i;
  @$core.pragma('dart2js:noInline')
  static LeaveResp create() => LeaveResp._();
  LeaveResp createEmptyInstance() => create();
  static $pb.PbList<LeaveResp> createRepeated() => $pb.PbList<LeaveResp>();
  @$core.pragma('dart2js:noInline')
  static LeaveResp getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<LeaveResp>(create);
  static LeaveResp? _defaultInstance;

  @$pb.TagNumber(1)
  SignalResult get result => $_getN(0);
  @$pb.TagNumber(1)
  set result(SignalResult v) { setField(1, v); }
  @$pb.TagNumber(1)
  $core.bool hasResult() => $_has(0);
  @$pb.TagNumber(1)
  void clearResult() => clearField(1);
}

class PushUserJoin extends $pb.GeneratedMessage {
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(const $core.bool.fromEnvironment('protobuf.omit_message_names') ? '' : 'PushUserJoin', createEmptyInstance: create)
    ..aOS(1, const $core.bool.fromEnvironment('protobuf.omit_field_names') ? '' : 'userId', protoName: 'userId')
    ..hasRequiredFields = false
  ;

  PushUserJoin._() : super();
  factory PushUserJoin({
    $core.String? userId,
  }) {
    final _result = create();
    if (userId != null) {
      _result.userId = userId;
    }
    return _result;
  }
  factory PushUserJoin.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory PushUserJoin.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  PushUserJoin clone() => PushUserJoin()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  PushUserJoin copyWith(void Function(PushUserJoin) updates) => super.copyWith((message) => updates(message as PushUserJoin)) as PushUserJoin; // ignore: deprecated_member_use
  $pb.BuilderInfo get info_ => _i;
  @$core.pragma('dart2js:noInline')
  static PushUserJoin create() => PushUserJoin._();
  PushUserJoin createEmptyInstance() => create();
  static $pb.PbList<PushUserJoin> createRepeated() => $pb.PbList<PushUserJoin>();
  @$core.pragma('dart2js:noInline')
  static PushUserJoin getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PushUserJoin>(create);
  static PushUserJoin? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get userId => $_getSZ(0);
  @$pb.TagNumber(1)
  set userId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasUserId() => $_has(0);
  @$pb.TagNumber(1)
  void clearUserId() => clearField(1);
}

class PushUserLeave extends $pb.GeneratedMessage {
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(const $core.bool.fromEnvironment('protobuf.omit_message_names') ? '' : 'PushUserLeave', createEmptyInstance: create)
    ..aOS(1, const $core.bool.fromEnvironment('protobuf.omit_field_names') ? '' : 'userId', protoName: 'userId')
    ..hasRequiredFields = false
  ;

  PushUserLeave._() : super();
  factory PushUserLeave({
    $core.String? userId,
  }) {
    final _result = create();
    if (userId != null) {
      _result.userId = userId;
    }
    return _result;
  }
  factory PushUserLeave.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory PushUserLeave.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  PushUserLeave clone() => PushUserLeave()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  PushUserLeave copyWith(void Function(PushUserLeave) updates) => super.copyWith((message) => updates(message as PushUserLeave)) as PushUserLeave; // ignore: deprecated_member_use
  $pb.BuilderInfo get info_ => _i;
  @$core.pragma('dart2js:noInline')
  static PushUserLeave create() => PushUserLeave._();
  PushUserLeave createEmptyInstance() => create();
  static $pb.PbList<PushUserLeave> createRepeated() => $pb.PbList<PushUserLeave>();
  @$core.pragma('dart2js:noInline')
  static PushUserLeave getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PushUserLeave>(create);
  static PushUserLeave? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get userId => $_getSZ(0);
  @$pb.TagNumber(1)
  set userId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasUserId() => $_has(0);
  @$pb.TagNumber(1)
  void clearUserId() => clearField(1);
}

class OfferReq extends $pb.GeneratedMessage {
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(const $core.bool.fromEnvironment('protobuf.omit_message_names') ? '' : 'OfferReq', createEmptyInstance: create)
    ..aOS(1, const $core.bool.fromEnvironment('protobuf.omit_field_names') ? '' : 'offer')
    ..hasRequiredFields = false
  ;

  OfferReq._() : super();
  factory OfferReq({
    $core.String? offer,
  }) {
    final _result = create();
    if (offer != null) {
      _result.offer = offer;
    }
    return _result;
  }
  factory OfferReq.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory OfferReq.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  OfferReq clone() => OfferReq()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  OfferReq copyWith(void Function(OfferReq) updates) => super.copyWith((message) => updates(message as OfferReq)) as OfferReq; // ignore: deprecated_member_use
  $pb.BuilderInfo get info_ => _i;
  @$core.pragma('dart2js:noInline')
  static OfferReq create() => OfferReq._();
  OfferReq createEmptyInstance() => create();
  static $pb.PbList<OfferReq> createRepeated() => $pb.PbList<OfferReq>();
  @$core.pragma('dart2js:noInline')
  static OfferReq getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<OfferReq>(create);
  static OfferReq? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get offer => $_getSZ(0);
  @$pb.TagNumber(1)
  set offer($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasOffer() => $_has(0);
  @$pb.TagNumber(1)
  void clearOffer() => clearField(1);
}

class OfferResp extends $pb.GeneratedMessage {
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(const $core.bool.fromEnvironment('protobuf.omit_message_names') ? '' : 'OfferResp', createEmptyInstance: create)
    ..aOS(1, const $core.bool.fromEnvironment('protobuf.omit_field_names') ? '' : 'answer')
    ..hasRequiredFields = false
  ;

  OfferResp._() : super();
  factory OfferResp({
    $core.String? answer,
  }) {
    final _result = create();
    if (answer != null) {
      _result.answer = answer;
    }
    return _result;
  }
  factory OfferResp.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory OfferResp.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  OfferResp clone() => OfferResp()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  OfferResp copyWith(void Function(OfferResp) updates) => super.copyWith((message) => updates(message as OfferResp)) as OfferResp; // ignore: deprecated_member_use
  $pb.BuilderInfo get info_ => _i;
  @$core.pragma('dart2js:noInline')
  static OfferResp create() => OfferResp._();
  OfferResp createEmptyInstance() => create();
  static $pb.PbList<OfferResp> createRepeated() => $pb.PbList<OfferResp>();
  @$core.pragma('dart2js:noInline')
  static OfferResp getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<OfferResp>(create);
  static OfferResp? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get answer => $_getSZ(0);
  @$pb.TagNumber(1)
  set answer($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasAnswer() => $_has(0);
  @$pb.TagNumber(1)
  void clearAnswer() => clearField(1);
}

class PushOffer extends $pb.GeneratedMessage {
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(const $core.bool.fromEnvironment('protobuf.omit_message_names') ? '' : 'PushOffer', createEmptyInstance: create)
    ..aOS(1, const $core.bool.fromEnvironment('protobuf.omit_field_names') ? '' : 'offer')
    ..hasRequiredFields = false
  ;

  PushOffer._() : super();
  factory PushOffer({
    $core.String? offer,
  }) {
    final _result = create();
    if (offer != null) {
      _result.offer = offer;
    }
    return _result;
  }
  factory PushOffer.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory PushOffer.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  PushOffer clone() => PushOffer()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  PushOffer copyWith(void Function(PushOffer) updates) => super.copyWith((message) => updates(message as PushOffer)) as PushOffer; // ignore: deprecated_member_use
  $pb.BuilderInfo get info_ => _i;
  @$core.pragma('dart2js:noInline')
  static PushOffer create() => PushOffer._();
  PushOffer createEmptyInstance() => create();
  static $pb.PbList<PushOffer> createRepeated() => $pb.PbList<PushOffer>();
  @$core.pragma('dart2js:noInline')
  static PushOffer getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PushOffer>(create);
  static PushOffer? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get offer => $_getSZ(0);
  @$pb.TagNumber(1)
  set offer($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasOffer() => $_has(0);
  @$pb.TagNumber(1)
  void clearOffer() => clearField(1);
}

class AnswerMsg extends $pb.GeneratedMessage {
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(const $core.bool.fromEnvironment('protobuf.omit_message_names') ? '' : 'AnswerMsg', createEmptyInstance: create)
    ..aOS(1, const $core.bool.fromEnvironment('protobuf.omit_field_names') ? '' : 'answer')
    ..hasRequiredFields = false
  ;

  AnswerMsg._() : super();
  factory AnswerMsg({
    $core.String? answer,
  }) {
    final _result = create();
    if (answer != null) {
      _result.answer = answer;
    }
    return _result;
  }
  factory AnswerMsg.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory AnswerMsg.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  AnswerMsg clone() => AnswerMsg()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  AnswerMsg copyWith(void Function(AnswerMsg) updates) => super.copyWith((message) => updates(message as AnswerMsg)) as AnswerMsg; // ignore: deprecated_member_use
  $pb.BuilderInfo get info_ => _i;
  @$core.pragma('dart2js:noInline')
  static AnswerMsg create() => AnswerMsg._();
  AnswerMsg createEmptyInstance() => create();
  static $pb.PbList<AnswerMsg> createRepeated() => $pb.PbList<AnswerMsg>();
  @$core.pragma('dart2js:noInline')
  static AnswerMsg getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<AnswerMsg>(create);
  static AnswerMsg? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get answer => $_getSZ(0);
  @$pb.TagNumber(1)
  set answer($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasAnswer() => $_has(0);
  @$pb.TagNumber(1)
  void clearAnswer() => clearField(1);
}

class PushUserAnswer extends $pb.GeneratedMessage {
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(const $core.bool.fromEnvironment('protobuf.omit_message_names') ? '' : 'PushUserAnswer', createEmptyInstance: create)
    ..aOS(1, const $core.bool.fromEnvironment('protobuf.omit_field_names') ? '' : 'answer')
    ..hasRequiredFields = false
  ;

  PushUserAnswer._() : super();
  factory PushUserAnswer({
    $core.String? answer,
  }) {
    final _result = create();
    if (answer != null) {
      _result.answer = answer;
    }
    return _result;
  }
  factory PushUserAnswer.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory PushUserAnswer.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  PushUserAnswer clone() => PushUserAnswer()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  PushUserAnswer copyWith(void Function(PushUserAnswer) updates) => super.copyWith((message) => updates(message as PushUserAnswer)) as PushUserAnswer; // ignore: deprecated_member_use
  $pb.BuilderInfo get info_ => _i;
  @$core.pragma('dart2js:noInline')
  static PushUserAnswer create() => PushUserAnswer._();
  PushUserAnswer createEmptyInstance() => create();
  static $pb.PbList<PushUserAnswer> createRepeated() => $pb.PbList<PushUserAnswer>();
  @$core.pragma('dart2js:noInline')
  static PushUserAnswer getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PushUserAnswer>(create);
  static PushUserAnswer? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get answer => $_getSZ(0);
  @$pb.TagNumber(1)
  set answer($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasAnswer() => $_has(0);
  @$pb.TagNumber(1)
  void clearAnswer() => clearField(1);
}

class TrickleMsg extends $pb.GeneratedMessage {
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(const $core.bool.fromEnvironment('protobuf.omit_message_names') ? '' : 'TrickleMsg', createEmptyInstance: create)
    ..aOS(1, const $core.bool.fromEnvironment('protobuf.omit_field_names') ? '' : 'trickle')
    ..hasRequiredFields = false
  ;

  TrickleMsg._() : super();
  factory TrickleMsg({
    $core.String? trickle,
  }) {
    final _result = create();
    if (trickle != null) {
      _result.trickle = trickle;
    }
    return _result;
  }
  factory TrickleMsg.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory TrickleMsg.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  TrickleMsg clone() => TrickleMsg()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  TrickleMsg copyWith(void Function(TrickleMsg) updates) => super.copyWith((message) => updates(message as TrickleMsg)) as TrickleMsg; // ignore: deprecated_member_use
  $pb.BuilderInfo get info_ => _i;
  @$core.pragma('dart2js:noInline')
  static TrickleMsg create() => TrickleMsg._();
  TrickleMsg createEmptyInstance() => create();
  static $pb.PbList<TrickleMsg> createRepeated() => $pb.PbList<TrickleMsg>();
  @$core.pragma('dart2js:noInline')
  static TrickleMsg getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<TrickleMsg>(create);
  static TrickleMsg? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get trickle => $_getSZ(0);
  @$pb.TagNumber(1)
  set trickle($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasTrickle() => $_has(0);
  @$pb.TagNumber(1)
  void clearTrickle() => clearField(1);
}

class MessageReq extends $pb.GeneratedMessage {
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(const $core.bool.fromEnvironment('protobuf.omit_message_names') ? '' : 'MessageReq', createEmptyInstance: create)
    ..aOS(1, const $core.bool.fromEnvironment('protobuf.omit_field_names') ? '' : 'msg')
    ..hasRequiredFields = false
  ;

  MessageReq._() : super();
  factory MessageReq({
    $core.String? msg,
  }) {
    final _result = create();
    if (msg != null) {
      _result.msg = msg;
    }
    return _result;
  }
  factory MessageReq.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory MessageReq.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  MessageReq clone() => MessageReq()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  MessageReq copyWith(void Function(MessageReq) updates) => super.copyWith((message) => updates(message as MessageReq)) as MessageReq; // ignore: deprecated_member_use
  $pb.BuilderInfo get info_ => _i;
  @$core.pragma('dart2js:noInline')
  static MessageReq create() => MessageReq._();
  MessageReq createEmptyInstance() => create();
  static $pb.PbList<MessageReq> createRepeated() => $pb.PbList<MessageReq>();
  @$core.pragma('dart2js:noInline')
  static MessageReq getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<MessageReq>(create);
  static MessageReq? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get msg => $_getSZ(0);
  @$pb.TagNumber(1)
  set msg($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasMsg() => $_has(0);
  @$pb.TagNumber(1)
  void clearMsg() => clearField(1);
}

class MessageResp extends $pb.GeneratedMessage {
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(const $core.bool.fromEnvironment('protobuf.omit_message_names') ? '' : 'MessageResp', createEmptyInstance: create)
    ..aOS(1, const $core.bool.fromEnvironment('protobuf.omit_field_names') ? '' : 'result')
    ..hasRequiredFields = false
  ;

  MessageResp._() : super();
  factory MessageResp({
    $core.String? result,
  }) {
    final _result = create();
    if (result != null) {
      _result.result = result;
    }
    return _result;
  }
  factory MessageResp.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory MessageResp.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  MessageResp clone() => MessageResp()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  MessageResp copyWith(void Function(MessageResp) updates) => super.copyWith((message) => updates(message as MessageResp)) as MessageResp; // ignore: deprecated_member_use
  $pb.BuilderInfo get info_ => _i;
  @$core.pragma('dart2js:noInline')
  static MessageResp create() => MessageResp._();
  MessageResp createEmptyInstance() => create();
  static $pb.PbList<MessageResp> createRepeated() => $pb.PbList<MessageResp>();
  @$core.pragma('dart2js:noInline')
  static MessageResp getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<MessageResp>(create);
  static MessageResp? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get result => $_getSZ(0);
  @$pb.TagNumber(1)
  set result($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasResult() => $_has(0);
  @$pb.TagNumber(1)
  void clearResult() => clearField(1);
}

class CallReq extends $pb.GeneratedMessage {
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(const $core.bool.fromEnvironment('protobuf.omit_message_names') ? '' : 'CallReq', createEmptyInstance: create)
    ..aOS(1, const $core.bool.fromEnvironment('protobuf.omit_field_names') ? '' : 'callId', protoName: 'callId')
    ..aOS(2, const $core.bool.fromEnvironment('protobuf.omit_field_names') ? '' : 'targetId', protoName: 'targetId')
    ..hasRequiredFields = false
  ;

  CallReq._() : super();
  factory CallReq({
    $core.String? callId,
    $core.String? targetId,
  }) {
    final _result = create();
    if (callId != null) {
      _result.callId = callId;
    }
    if (targetId != null) {
      _result.targetId = targetId;
    }
    return _result;
  }
  factory CallReq.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory CallReq.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  CallReq clone() => CallReq()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  CallReq copyWith(void Function(CallReq) updates) => super.copyWith((message) => updates(message as CallReq)) as CallReq; // ignore: deprecated_member_use
  $pb.BuilderInfo get info_ => _i;
  @$core.pragma('dart2js:noInline')
  static CallReq create() => CallReq._();
  CallReq createEmptyInstance() => create();
  static $pb.PbList<CallReq> createRepeated() => $pb.PbList<CallReq>();
  @$core.pragma('dart2js:noInline')
  static CallReq getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<CallReq>(create);
  static CallReq? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get callId => $_getSZ(0);
  @$pb.TagNumber(1)
  set callId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasCallId() => $_has(0);
  @$pb.TagNumber(1)
  void clearCallId() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get targetId => $_getSZ(1);
  @$pb.TagNumber(2)
  set targetId($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasTargetId() => $_has(1);
  @$pb.TagNumber(2)
  void clearTargetId() => clearField(2);
}

class CallResp extends $pb.GeneratedMessage {
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(const $core.bool.fromEnvironment('protobuf.omit_message_names') ? '' : 'CallResp', createEmptyInstance: create)
    ..e<SignalResult>(1, const $core.bool.fromEnvironment('protobuf.omit_field_names') ? '' : 'result', $pb.PbFieldType.OE, defaultOrMaker: SignalResult.Fail, valueOf: SignalResult.valueOf, enumValues: SignalResult.values)
    ..aOS(2, const $core.bool.fromEnvironment('protobuf.omit_field_names') ? '' : 'roomId', protoName: 'roomId')
    ..hasRequiredFields = false
  ;

  CallResp._() : super();
  factory CallResp({
    SignalResult? result,
    $core.String? roomId,
  }) {
    final _result = create();
    if (result != null) {
      _result.result = result;
    }
    if (roomId != null) {
      _result.roomId = roomId;
    }
    return _result;
  }
  factory CallResp.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory CallResp.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  CallResp clone() => CallResp()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  CallResp copyWith(void Function(CallResp) updates) => super.copyWith((message) => updates(message as CallResp)) as CallResp; // ignore: deprecated_member_use
  $pb.BuilderInfo get info_ => _i;
  @$core.pragma('dart2js:noInline')
  static CallResp create() => CallResp._();
  CallResp createEmptyInstance() => create();
  static $pb.PbList<CallResp> createRepeated() => $pb.PbList<CallResp>();
  @$core.pragma('dart2js:noInline')
  static CallResp getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<CallResp>(create);
  static CallResp? _defaultInstance;

  @$pb.TagNumber(1)
  SignalResult get result => $_getN(0);
  @$pb.TagNumber(1)
  set result(SignalResult v) { setField(1, v); }
  @$pb.TagNumber(1)
  $core.bool hasResult() => $_has(0);
  @$pb.TagNumber(1)
  void clearResult() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get roomId => $_getSZ(1);
  @$pb.TagNumber(2)
  set roomId($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasRoomId() => $_has(1);
  @$pb.TagNumber(2)
  void clearRoomId() => clearField(2);
}

class PushCall extends $pb.GeneratedMessage {
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(const $core.bool.fromEnvironment('protobuf.omit_message_names') ? '' : 'PushCall', createEmptyInstance: create)
    ..aOS(1, const $core.bool.fromEnvironment('protobuf.omit_field_names') ? '' : 'callId', protoName: 'callId')
    ..aOS(2, const $core.bool.fromEnvironment('protobuf.omit_field_names') ? '' : 'targetId', protoName: 'targetId')
    ..aOS(3, const $core.bool.fromEnvironment('protobuf.omit_field_names') ? '' : 'roomId', protoName: 'roomId')
    ..hasRequiredFields = false
  ;

  PushCall._() : super();
  factory PushCall({
    $core.String? callId,
    $core.String? targetId,
    $core.String? roomId,
  }) {
    final _result = create();
    if (callId != null) {
      _result.callId = callId;
    }
    if (targetId != null) {
      _result.targetId = targetId;
    }
    if (roomId != null) {
      _result.roomId = roomId;
    }
    return _result;
  }
  factory PushCall.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory PushCall.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  PushCall clone() => PushCall()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  PushCall copyWith(void Function(PushCall) updates) => super.copyWith((message) => updates(message as PushCall)) as PushCall; // ignore: deprecated_member_use
  $pb.BuilderInfo get info_ => _i;
  @$core.pragma('dart2js:noInline')
  static PushCall create() => PushCall._();
  PushCall createEmptyInstance() => create();
  static $pb.PbList<PushCall> createRepeated() => $pb.PbList<PushCall>();
  @$core.pragma('dart2js:noInline')
  static PushCall getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PushCall>(create);
  static PushCall? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get callId => $_getSZ(0);
  @$pb.TagNumber(1)
  set callId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasCallId() => $_has(0);
  @$pb.TagNumber(1)
  void clearCallId() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get targetId => $_getSZ(1);
  @$pb.TagNumber(2)
  set targetId($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasTargetId() => $_has(1);
  @$pb.TagNumber(2)
  void clearTargetId() => clearField(2);

  @$pb.TagNumber(3)
  $core.String get roomId => $_getSZ(2);
  @$pb.TagNumber(3)
  set roomId($core.String v) { $_setString(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasRoomId() => $_has(2);
  @$pb.TagNumber(3)
  void clearRoomId() => clearField(3);
}

class AcceptReq extends $pb.GeneratedMessage {
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(const $core.bool.fromEnvironment('protobuf.omit_message_names') ? '' : 'AcceptReq', createEmptyInstance: create)
    ..aOS(1, const $core.bool.fromEnvironment('protobuf.omit_field_names') ? '' : 'callId', protoName: 'callId')
    ..aOS(2, const $core.bool.fromEnvironment('protobuf.omit_field_names') ? '' : 'targetId', protoName: 'targetId')
    ..aOS(3, const $core.bool.fromEnvironment('protobuf.omit_field_names') ? '' : 'roomId', protoName: 'roomId')
    ..hasRequiredFields = false
  ;

  AcceptReq._() : super();
  factory AcceptReq({
    $core.String? callId,
    $core.String? targetId,
    $core.String? roomId,
  }) {
    final _result = create();
    if (callId != null) {
      _result.callId = callId;
    }
    if (targetId != null) {
      _result.targetId = targetId;
    }
    if (roomId != null) {
      _result.roomId = roomId;
    }
    return _result;
  }
  factory AcceptReq.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory AcceptReq.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  AcceptReq clone() => AcceptReq()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  AcceptReq copyWith(void Function(AcceptReq) updates) => super.copyWith((message) => updates(message as AcceptReq)) as AcceptReq; // ignore: deprecated_member_use
  $pb.BuilderInfo get info_ => _i;
  @$core.pragma('dart2js:noInline')
  static AcceptReq create() => AcceptReq._();
  AcceptReq createEmptyInstance() => create();
  static $pb.PbList<AcceptReq> createRepeated() => $pb.PbList<AcceptReq>();
  @$core.pragma('dart2js:noInline')
  static AcceptReq getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<AcceptReq>(create);
  static AcceptReq? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get callId => $_getSZ(0);
  @$pb.TagNumber(1)
  set callId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasCallId() => $_has(0);
  @$pb.TagNumber(1)
  void clearCallId() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get targetId => $_getSZ(1);
  @$pb.TagNumber(2)
  set targetId($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasTargetId() => $_has(1);
  @$pb.TagNumber(2)
  void clearTargetId() => clearField(2);

  @$pb.TagNumber(3)
  $core.String get roomId => $_getSZ(2);
  @$pb.TagNumber(3)
  set roomId($core.String v) { $_setString(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasRoomId() => $_has(2);
  @$pb.TagNumber(3)
  void clearRoomId() => clearField(3);
}

class AcceptResp extends $pb.GeneratedMessage {
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(const $core.bool.fromEnvironment('protobuf.omit_message_names') ? '' : 'AcceptResp', createEmptyInstance: create)
    ..e<SignalResult>(1, const $core.bool.fromEnvironment('protobuf.omit_field_names') ? '' : 'result', $pb.PbFieldType.OE, defaultOrMaker: SignalResult.Fail, valueOf: SignalResult.valueOf, enumValues: SignalResult.values)
    ..aOS(2, const $core.bool.fromEnvironment('protobuf.omit_field_names') ? '' : 'roomId', protoName: 'roomId')
    ..hasRequiredFields = false
  ;

  AcceptResp._() : super();
  factory AcceptResp({
    SignalResult? result,
    $core.String? roomId,
  }) {
    final _result = create();
    if (result != null) {
      _result.result = result;
    }
    if (roomId != null) {
      _result.roomId = roomId;
    }
    return _result;
  }
  factory AcceptResp.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory AcceptResp.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  AcceptResp clone() => AcceptResp()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  AcceptResp copyWith(void Function(AcceptResp) updates) => super.copyWith((message) => updates(message as AcceptResp)) as AcceptResp; // ignore: deprecated_member_use
  $pb.BuilderInfo get info_ => _i;
  @$core.pragma('dart2js:noInline')
  static AcceptResp create() => AcceptResp._();
  AcceptResp createEmptyInstance() => create();
  static $pb.PbList<AcceptResp> createRepeated() => $pb.PbList<AcceptResp>();
  @$core.pragma('dart2js:noInline')
  static AcceptResp getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<AcceptResp>(create);
  static AcceptResp? _defaultInstance;

  @$pb.TagNumber(1)
  SignalResult get result => $_getN(0);
  @$pb.TagNumber(1)
  set result(SignalResult v) { setField(1, v); }
  @$pb.TagNumber(1)
  $core.bool hasResult() => $_has(0);
  @$pb.TagNumber(1)
  void clearResult() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get roomId => $_getSZ(1);
  @$pb.TagNumber(2)
  set roomId($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasRoomId() => $_has(1);
  @$pb.TagNumber(2)
  void clearRoomId() => clearField(2);
}

class CallResult extends $pb.GeneratedMessage {
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(const $core.bool.fromEnvironment('protobuf.omit_message_names') ? '' : 'CallResult', createEmptyInstance: create)
    ..aOS(1, const $core.bool.fromEnvironment('protobuf.omit_field_names') ? '' : 'callId', protoName: 'callId')
    ..aOS(2, const $core.bool.fromEnvironment('protobuf.omit_field_names') ? '' : 'targetId', protoName: 'targetId')
    ..aOS(3, const $core.bool.fromEnvironment('protobuf.omit_field_names') ? '' : 'roomId', protoName: 'roomId')
    ..e<SignalResult>(5, const $core.bool.fromEnvironment('protobuf.omit_field_names') ? '' : 'result', $pb.PbFieldType.OE, defaultOrMaker: SignalResult.Fail, valueOf: SignalResult.valueOf, enumValues: SignalResult.values)
    ..hasRequiredFields = false
  ;

  CallResult._() : super();
  factory CallResult({
    $core.String? callId,
    $core.String? targetId,
    $core.String? roomId,
    SignalResult? result,
  }) {
    final _result = create();
    if (callId != null) {
      _result.callId = callId;
    }
    if (targetId != null) {
      _result.targetId = targetId;
    }
    if (roomId != null) {
      _result.roomId = roomId;
    }
    if (result != null) {
      _result.result = result;
    }
    return _result;
  }
  factory CallResult.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory CallResult.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  CallResult clone() => CallResult()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  CallResult copyWith(void Function(CallResult) updates) => super.copyWith((message) => updates(message as CallResult)) as CallResult; // ignore: deprecated_member_use
  $pb.BuilderInfo get info_ => _i;
  @$core.pragma('dart2js:noInline')
  static CallResult create() => CallResult._();
  CallResult createEmptyInstance() => create();
  static $pb.PbList<CallResult> createRepeated() => $pb.PbList<CallResult>();
  @$core.pragma('dart2js:noInline')
  static CallResult getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<CallResult>(create);
  static CallResult? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get callId => $_getSZ(0);
  @$pb.TagNumber(1)
  set callId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasCallId() => $_has(0);
  @$pb.TagNumber(1)
  void clearCallId() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get targetId => $_getSZ(1);
  @$pb.TagNumber(2)
  set targetId($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasTargetId() => $_has(1);
  @$pb.TagNumber(2)
  void clearTargetId() => clearField(2);

  @$pb.TagNumber(3)
  $core.String get roomId => $_getSZ(2);
  @$pb.TagNumber(3)
  set roomId($core.String v) { $_setString(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasRoomId() => $_has(2);
  @$pb.TagNumber(3)
  void clearRoomId() => clearField(3);

  @$pb.TagNumber(5)
  SignalResult get result => $_getN(3);
  @$pb.TagNumber(5)
  set result(SignalResult v) { setField(5, v); }
  @$pb.TagNumber(5)
  $core.bool hasResult() => $_has(3);
  @$pb.TagNumber(5)
  void clearResult() => clearField(5);
}

class RejectReq extends $pb.GeneratedMessage {
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(const $core.bool.fromEnvironment('protobuf.omit_message_names') ? '' : 'RejectReq', createEmptyInstance: create)
    ..aOS(1, const $core.bool.fromEnvironment('protobuf.omit_field_names') ? '' : 'callId', protoName: 'callId')
    ..aOS(2, const $core.bool.fromEnvironment('protobuf.omit_field_names') ? '' : 'targetId', protoName: 'targetId')
    ..aOS(3, const $core.bool.fromEnvironment('protobuf.omit_field_names') ? '' : 'roomId', protoName: 'roomId')
    ..hasRequiredFields = false
  ;

  RejectReq._() : super();
  factory RejectReq({
    $core.String? callId,
    $core.String? targetId,
    $core.String? roomId,
  }) {
    final _result = create();
    if (callId != null) {
      _result.callId = callId;
    }
    if (targetId != null) {
      _result.targetId = targetId;
    }
    if (roomId != null) {
      _result.roomId = roomId;
    }
    return _result;
  }
  factory RejectReq.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory RejectReq.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  RejectReq clone() => RejectReq()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  RejectReq copyWith(void Function(RejectReq) updates) => super.copyWith((message) => updates(message as RejectReq)) as RejectReq; // ignore: deprecated_member_use
  $pb.BuilderInfo get info_ => _i;
  @$core.pragma('dart2js:noInline')
  static RejectReq create() => RejectReq._();
  RejectReq createEmptyInstance() => create();
  static $pb.PbList<RejectReq> createRepeated() => $pb.PbList<RejectReq>();
  @$core.pragma('dart2js:noInline')
  static RejectReq getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<RejectReq>(create);
  static RejectReq? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get callId => $_getSZ(0);
  @$pb.TagNumber(1)
  set callId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasCallId() => $_has(0);
  @$pb.TagNumber(1)
  void clearCallId() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get targetId => $_getSZ(1);
  @$pb.TagNumber(2)
  set targetId($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasTargetId() => $_has(1);
  @$pb.TagNumber(2)
  void clearTargetId() => clearField(2);

  @$pb.TagNumber(3)
  $core.String get roomId => $_getSZ(2);
  @$pb.TagNumber(3)
  set roomId($core.String v) { $_setString(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasRoomId() => $_has(2);
  @$pb.TagNumber(3)
  void clearRoomId() => clearField(3);
}

class RejectResp extends $pb.GeneratedMessage {
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(const $core.bool.fromEnvironment('protobuf.omit_message_names') ? '' : 'RejectResp', createEmptyInstance: create)
    ..e<SignalResult>(1, const $core.bool.fromEnvironment('protobuf.omit_field_names') ? '' : 'result', $pb.PbFieldType.OE, defaultOrMaker: SignalResult.Fail, valueOf: SignalResult.valueOf, enumValues: SignalResult.values)
    ..hasRequiredFields = false
  ;

  RejectResp._() : super();
  factory RejectResp({
    SignalResult? result,
  }) {
    final _result = create();
    if (result != null) {
      _result.result = result;
    }
    return _result;
  }
  factory RejectResp.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory RejectResp.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  RejectResp clone() => RejectResp()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  RejectResp copyWith(void Function(RejectResp) updates) => super.copyWith((message) => updates(message as RejectResp)) as RejectResp; // ignore: deprecated_member_use
  $pb.BuilderInfo get info_ => _i;
  @$core.pragma('dart2js:noInline')
  static RejectResp create() => RejectResp._();
  RejectResp createEmptyInstance() => create();
  static $pb.PbList<RejectResp> createRepeated() => $pb.PbList<RejectResp>();
  @$core.pragma('dart2js:noInline')
  static RejectResp getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<RejectResp>(create);
  static RejectResp? _defaultInstance;

  @$pb.TagNumber(1)
  SignalResult get result => $_getN(0);
  @$pb.TagNumber(1)
  set result(SignalResult v) { setField(1, v); }
  @$pb.TagNumber(1)
  $core.bool hasResult() => $_has(0);
  @$pb.TagNumber(1)
  void clearResult() => clearField(1);
}

class HangupReq extends $pb.GeneratedMessage {
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(const $core.bool.fromEnvironment('protobuf.omit_message_names') ? '' : 'HangupReq', createEmptyInstance: create)
    ..aOS(1, const $core.bool.fromEnvironment('protobuf.omit_field_names') ? '' : 'callId', protoName: 'callId')
    ..aOS(2, const $core.bool.fromEnvironment('protobuf.omit_field_names') ? '' : 'targetId', protoName: 'targetId')
    ..aOS(3, const $core.bool.fromEnvironment('protobuf.omit_field_names') ? '' : 'roomId', protoName: 'roomId')
    ..hasRequiredFields = false
  ;

  HangupReq._() : super();
  factory HangupReq({
    $core.String? callId,
    $core.String? targetId,
    $core.String? roomId,
  }) {
    final _result = create();
    if (callId != null) {
      _result.callId = callId;
    }
    if (targetId != null) {
      _result.targetId = targetId;
    }
    if (roomId != null) {
      _result.roomId = roomId;
    }
    return _result;
  }
  factory HangupReq.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory HangupReq.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  HangupReq clone() => HangupReq()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  HangupReq copyWith(void Function(HangupReq) updates) => super.copyWith((message) => updates(message as HangupReq)) as HangupReq; // ignore: deprecated_member_use
  $pb.BuilderInfo get info_ => _i;
  @$core.pragma('dart2js:noInline')
  static HangupReq create() => HangupReq._();
  HangupReq createEmptyInstance() => create();
  static $pb.PbList<HangupReq> createRepeated() => $pb.PbList<HangupReq>();
  @$core.pragma('dart2js:noInline')
  static HangupReq getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<HangupReq>(create);
  static HangupReq? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get callId => $_getSZ(0);
  @$pb.TagNumber(1)
  set callId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasCallId() => $_has(0);
  @$pb.TagNumber(1)
  void clearCallId() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get targetId => $_getSZ(1);
  @$pb.TagNumber(2)
  set targetId($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasTargetId() => $_has(1);
  @$pb.TagNumber(2)
  void clearTargetId() => clearField(2);

  @$pb.TagNumber(3)
  $core.String get roomId => $_getSZ(2);
  @$pb.TagNumber(3)
  set roomId($core.String v) { $_setString(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasRoomId() => $_has(2);
  @$pb.TagNumber(3)
  void clearRoomId() => clearField(3);
}

class HangupResp extends $pb.GeneratedMessage {
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(const $core.bool.fromEnvironment('protobuf.omit_message_names') ? '' : 'HangupResp', createEmptyInstance: create)
    ..e<SignalResult>(1, const $core.bool.fromEnvironment('protobuf.omit_field_names') ? '' : 'result', $pb.PbFieldType.OE, defaultOrMaker: SignalResult.Fail, valueOf: SignalResult.valueOf, enumValues: SignalResult.values)
    ..hasRequiredFields = false
  ;

  HangupResp._() : super();
  factory HangupResp({
    SignalResult? result,
  }) {
    final _result = create();
    if (result != null) {
      _result.result = result;
    }
    return _result;
  }
  factory HangupResp.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory HangupResp.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  HangupResp clone() => HangupResp()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  HangupResp copyWith(void Function(HangupResp) updates) => super.copyWith((message) => updates(message as HangupResp)) as HangupResp; // ignore: deprecated_member_use
  $pb.BuilderInfo get info_ => _i;
  @$core.pragma('dart2js:noInline')
  static HangupResp create() => HangupResp._();
  HangupResp createEmptyInstance() => create();
  static $pb.PbList<HangupResp> createRepeated() => $pb.PbList<HangupResp>();
  @$core.pragma('dart2js:noInline')
  static HangupResp getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<HangupResp>(create);
  static HangupResp? _defaultInstance;

  @$pb.TagNumber(1)
  SignalResult get result => $_getN(0);
  @$pb.TagNumber(1)
  set result(SignalResult v) { setField(1, v); }
  @$pb.TagNumber(1)
  $core.bool hasResult() => $_has(0);
  @$pb.TagNumber(1)
  void clearResult() => clearField(1);
}

class PushHangup extends $pb.GeneratedMessage {
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(const $core.bool.fromEnvironment('protobuf.omit_message_names') ? '' : 'PushHangup', createEmptyInstance: create)
    ..aOS(1, const $core.bool.fromEnvironment('protobuf.omit_field_names') ? '' : 'callId', protoName: 'callId')
    ..aOS(2, const $core.bool.fromEnvironment('protobuf.omit_field_names') ? '' : 'targetId', protoName: 'targetId')
    ..aOS(3, const $core.bool.fromEnvironment('protobuf.omit_field_names') ? '' : 'roomId', protoName: 'roomId')
    ..hasRequiredFields = false
  ;

  PushHangup._() : super();
  factory PushHangup({
    $core.String? callId,
    $core.String? targetId,
    $core.String? roomId,
  }) {
    final _result = create();
    if (callId != null) {
      _result.callId = callId;
    }
    if (targetId != null) {
      _result.targetId = targetId;
    }
    if (roomId != null) {
      _result.roomId = roomId;
    }
    return _result;
  }
  factory PushHangup.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory PushHangup.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  PushHangup clone() => PushHangup()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  PushHangup copyWith(void Function(PushHangup) updates) => super.copyWith((message) => updates(message as PushHangup)) as PushHangup; // ignore: deprecated_member_use
  $pb.BuilderInfo get info_ => _i;
  @$core.pragma('dart2js:noInline')
  static PushHangup create() => PushHangup._();
  PushHangup createEmptyInstance() => create();
  static $pb.PbList<PushHangup> createRepeated() => $pb.PbList<PushHangup>();
  @$core.pragma('dart2js:noInline')
  static PushHangup getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PushHangup>(create);
  static PushHangup? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get callId => $_getSZ(0);
  @$pb.TagNumber(1)
  set callId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasCallId() => $_has(0);
  @$pb.TagNumber(1)
  void clearCallId() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get targetId => $_getSZ(1);
  @$pb.TagNumber(2)
  set targetId($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasTargetId() => $_has(1);
  @$pb.TagNumber(2)
  void clearTargetId() => clearField(2);

  @$pb.TagNumber(3)
  $core.String get roomId => $_getSZ(2);
  @$pb.TagNumber(3)
  set roomId($core.String v) { $_setString(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasRoomId() => $_has(2);
  @$pb.TagNumber(3)
  void clearRoomId() => clearField(3);
}

