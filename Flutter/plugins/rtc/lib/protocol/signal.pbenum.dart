///
//  Generated code. Do not modify.
//  source: signal.proto
//
// @dart = 2.12
// ignore_for_file: annotate_overrides,camel_case_types,constant_identifier_names,directives_ordering,library_prefixes,non_constant_identifier_names,prefer_final_fields,return_of_invalid_type,unnecessary_const,unnecessary_import,unnecessary_this,unused_import,unused_shown_name

// ignore_for_file: UNDEFINED_SHOWN_NAME
import 'dart:core' as $core;
import 'package:protobuf/protobuf.dart' as $pb;

class Signal extends $pb.ProtobufEnum {
  static const Signal IdCreateReq = Signal._(0, const $core.bool.fromEnvironment('protobuf.omit_enum_names') ? '' : 'IdCreateReq');
  static const Signal IdCreateResp = Signal._(1, const $core.bool.fromEnvironment('protobuf.omit_enum_names') ? '' : 'IdCreateResp');
  static const Signal IdJoinReq = Signal._(2, const $core.bool.fromEnvironment('protobuf.omit_enum_names') ? '' : 'IdJoinReq');
  static const Signal IdJoinResp = Signal._(3, const $core.bool.fromEnvironment('protobuf.omit_enum_names') ? '' : 'IdJoinResp');
  static const Signal IdLeaveReq = Signal._(4, const $core.bool.fromEnvironment('protobuf.omit_enum_names') ? '' : 'IdLeaveReq');
  static const Signal IdLeaveResp = Signal._(5, const $core.bool.fromEnvironment('protobuf.omit_enum_names') ? '' : 'IdLeaveResp');
  static const Signal IdPushUserJoin = Signal._(6, const $core.bool.fromEnvironment('protobuf.omit_enum_names') ? '' : 'IdPushUserJoin');
  static const Signal IdPushUserLeave = Signal._(7, const $core.bool.fromEnvironment('protobuf.omit_enum_names') ? '' : 'IdPushUserLeave');
  static const Signal IdOfferReq = Signal._(8, const $core.bool.fromEnvironment('protobuf.omit_enum_names') ? '' : 'IdOfferReq');
  static const Signal IdOfferResp = Signal._(9, const $core.bool.fromEnvironment('protobuf.omit_enum_names') ? '' : 'IdOfferResp');
  static const Signal IdPushOffer = Signal._(10, const $core.bool.fromEnvironment('protobuf.omit_enum_names') ? '' : 'IdPushOffer');
  static const Signal IdAnswerMsg = Signal._(11, const $core.bool.fromEnvironment('protobuf.omit_enum_names') ? '' : 'IdAnswerMsg');
  static const Signal IdTrickle = Signal._(12, const $core.bool.fromEnvironment('protobuf.omit_enum_names') ? '' : 'IdTrickle');
  static const Signal IdMessageReq = Signal._(13, const $core.bool.fromEnvironment('protobuf.omit_enum_names') ? '' : 'IdMessageReq');
  static const Signal IdMessageResp = Signal._(14, const $core.bool.fromEnvironment('protobuf.omit_enum_names') ? '' : 'IdMessageResp');
  static const Signal IdCallReq = Signal._(15, const $core.bool.fromEnvironment('protobuf.omit_enum_names') ? '' : 'IdCallReq');
  static const Signal IdCallResp = Signal._(16, const $core.bool.fromEnvironment('protobuf.omit_enum_names') ? '' : 'IdCallResp');
  static const Signal IdPushCall = Signal._(17, const $core.bool.fromEnvironment('protobuf.omit_enum_names') ? '' : 'IdPushCall');
  static const Signal IdAcceptReq = Signal._(18, const $core.bool.fromEnvironment('protobuf.omit_enum_names') ? '' : 'IdAcceptReq');
  static const Signal IdAcceptResp = Signal._(19, const $core.bool.fromEnvironment('protobuf.omit_enum_names') ? '' : 'IdAcceptResp');
  static const Signal IdRejectReq = Signal._(20, const $core.bool.fromEnvironment('protobuf.omit_enum_names') ? '' : 'IdRejectReq');
  static const Signal IdRejectResp = Signal._(21, const $core.bool.fromEnvironment('protobuf.omit_enum_names') ? '' : 'IdRejectResp');
  static const Signal IdCallResult = Signal._(22, const $core.bool.fromEnvironment('protobuf.omit_enum_names') ? '' : 'IdCallResult');
  static const Signal IdHangupReq = Signal._(23, const $core.bool.fromEnvironment('protobuf.omit_enum_names') ? '' : 'IdHangupReq');
  static const Signal IdHangupResp = Signal._(24, const $core.bool.fromEnvironment('protobuf.omit_enum_names') ? '' : 'IdHangupResp');
  static const Signal IdPushHangup = Signal._(25, const $core.bool.fromEnvironment('protobuf.omit_enum_names') ? '' : 'IdPushHangup');

  static const $core.List<Signal> values = <Signal> [
    IdCreateReq,
    IdCreateResp,
    IdJoinReq,
    IdJoinResp,
    IdLeaveReq,
    IdLeaveResp,
    IdPushUserJoin,
    IdPushUserLeave,
    IdOfferReq,
    IdOfferResp,
    IdPushOffer,
    IdAnswerMsg,
    IdTrickle,
    IdMessageReq,
    IdMessageResp,
    IdCallReq,
    IdCallResp,
    IdPushCall,
    IdAcceptReq,
    IdAcceptResp,
    IdRejectReq,
    IdRejectResp,
    IdCallResult,
    IdHangupReq,
    IdHangupResp,
    IdPushHangup,
  ];

  static final $core.Map<$core.int, Signal> _byValue = $pb.ProtobufEnum.initByValue(values);
  static Signal? valueOf($core.int value) => _byValue[value];

  const Signal._($core.int v, $core.String n) : super(v, n);
}

class SignalResult extends $pb.ProtobufEnum {
  static const SignalResult Fail = SignalResult._(0, const $core.bool.fromEnvironment('protobuf.omit_enum_names') ? '' : 'Fail');
  static const SignalResult Success = SignalResult._(1, const $core.bool.fromEnvironment('protobuf.omit_enum_names') ? '' : 'Success');
  static const SignalResult Full = SignalResult._(2, const $core.bool.fromEnvironment('protobuf.omit_enum_names') ? '' : 'Full');
  static const SignalResult Accept = SignalResult._(3, const $core.bool.fromEnvironment('protobuf.omit_enum_names') ? '' : 'Accept');
  static const SignalResult Reject = SignalResult._(4, const $core.bool.fromEnvironment('protobuf.omit_enum_names') ? '' : 'Reject');
  static const SignalResult Cancel = SignalResult._(5, const $core.bool.fromEnvironment('protobuf.omit_enum_names') ? '' : 'Cancel');
  static const SignalResult TimeOut = SignalResult._(6, const $core.bool.fromEnvironment('protobuf.omit_enum_names') ? '' : 'TimeOut');
  static const SignalResult NetError = SignalResult._(7, const $core.bool.fromEnvironment('protobuf.omit_enum_names') ? '' : 'NetError');
  static const SignalResult Outline = SignalResult._(8, const $core.bool.fromEnvironment('protobuf.omit_enum_names') ? '' : 'Outline');
  static const SignalResult Bebusy = SignalResult._(9, const $core.bool.fromEnvironment('protobuf.omit_enum_names') ? '' : 'Bebusy');

  static const $core.List<SignalResult> values = <SignalResult> [
    Fail,
    Success,
    Full,
    Accept,
    Reject,
    Cancel,
    TimeOut,
    NetError,
    Outline,
    Bebusy,
  ];

  static final $core.Map<$core.int, SignalResult> _byValue = $pb.ProtobufEnum.initByValue(values);
  static SignalResult? valueOf($core.int value) => _byValue[value];

  const SignalResult._($core.int v, $core.String n) : super(v, n);
}

