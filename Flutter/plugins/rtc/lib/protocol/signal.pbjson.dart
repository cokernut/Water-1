///
//  Generated code. Do not modify.
//  source: signal.proto
//
// @dart = 2.12
// ignore_for_file: annotate_overrides,camel_case_types,constant_identifier_names,deprecated_member_use_from_same_package,directives_ordering,library_prefixes,non_constant_identifier_names,prefer_final_fields,return_of_invalid_type,unnecessary_const,unnecessary_import,unnecessary_this,unused_import,unused_shown_name

import 'dart:core' as $core;
import 'dart:convert' as $convert;
import 'dart:typed_data' as $typed_data;
@$core.Deprecated('Use signalDescriptor instead')
const Signal$json = const {
  '1': 'Signal',
  '2': const [
    const {'1': 'IdCreateReq', '2': 0},
    const {'1': 'IdCreateResp', '2': 1},
    const {'1': 'IdJoinReq', '2': 2},
    const {'1': 'IdJoinResp', '2': 3},
    const {'1': 'IdLeaveReq', '2': 4},
    const {'1': 'IdLeaveResp', '2': 5},
    const {'1': 'IdPushUserJoin', '2': 6},
    const {'1': 'IdPushUserLeave', '2': 7},
    const {'1': 'IdOfferReq', '2': 8},
    const {'1': 'IdOfferResp', '2': 9},
    const {'1': 'IdPushOffer', '2': 10},
    const {'1': 'IdAnswerMsg', '2': 11},
    const {'1': 'IdTrickle', '2': 12},
    const {'1': 'IdMessageReq', '2': 13},
    const {'1': 'IdMessageResp', '2': 14},
    const {'1': 'IdCallReq', '2': 15},
    const {'1': 'IdCallResp', '2': 16},
    const {'1': 'IdPushCall', '2': 17},
    const {'1': 'IdAcceptReq', '2': 18},
    const {'1': 'IdAcceptResp', '2': 19},
    const {'1': 'IdRejectReq', '2': 20},
    const {'1': 'IdRejectResp', '2': 21},
    const {'1': 'IdCallResult', '2': 22},
    const {'1': 'IdHangupReq', '2': 23},
    const {'1': 'IdHangupResp', '2': 24},
    const {'1': 'IdPushHangup', '2': 25},
  ],
};

/// Descriptor for `Signal`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List signalDescriptor = $convert.base64Decode('CgZTaWduYWwSDwoLSWRDcmVhdGVSZXEQABIQCgxJZENyZWF0ZVJlc3AQARINCglJZEpvaW5SZXEQAhIOCgpJZEpvaW5SZXNwEAMSDgoKSWRMZWF2ZVJlcRAEEg8KC0lkTGVhdmVSZXNwEAUSEgoOSWRQdXNoVXNlckpvaW4QBhITCg9JZFB1c2hVc2VyTGVhdmUQBxIOCgpJZE9mZmVyUmVxEAgSDwoLSWRPZmZlclJlc3AQCRIPCgtJZFB1c2hPZmZlchAKEg8KC0lkQW5zd2VyTXNnEAsSDQoJSWRUcmlja2xlEAwSEAoMSWRNZXNzYWdlUmVxEA0SEQoNSWRNZXNzYWdlUmVzcBAOEg0KCUlkQ2FsbFJlcRAPEg4KCklkQ2FsbFJlc3AQEBIOCgpJZFB1c2hDYWxsEBESDwoLSWRBY2NlcHRSZXEQEhIQCgxJZEFjY2VwdFJlc3AQExIPCgtJZFJlamVjdFJlcRAUEhAKDElkUmVqZWN0UmVzcBAVEhAKDElkQ2FsbFJlc3VsdBAWEg8KC0lkSGFuZ3VwUmVxEBcSEAoMSWRIYW5ndXBSZXNwEBgSEAoMSWRQdXNoSGFuZ3VwEBk=');
@$core.Deprecated('Use signalResultDescriptor instead')
const SignalResult$json = const {
  '1': 'SignalResult',
  '2': const [
    const {'1': 'Fail', '2': 0},
    const {'1': 'Success', '2': 1},
    const {'1': 'Full', '2': 2},
    const {'1': 'Accept', '2': 3},
    const {'1': 'Reject', '2': 4},
    const {'1': 'Cancel', '2': 5},
    const {'1': 'TimeOut', '2': 6},
    const {'1': 'NetError', '2': 7},
    const {'1': 'Outline', '2': 8},
    const {'1': 'Bebusy', '2': 9},
  ],
};

/// Descriptor for `SignalResult`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List signalResultDescriptor = $convert.base64Decode('CgxTaWduYWxSZXN1bHQSCAoERmFpbBAAEgsKB1N1Y2Nlc3MQARIICgRGdWxsEAISCgoGQWNjZXB0EAMSCgoGUmVqZWN0EAQSCgoGQ2FuY2VsEAUSCwoHVGltZU91dBAGEgwKCE5ldEVycm9yEAcSCwoHT3V0bGluZRAIEgoKBkJlYnVzeRAJ');
@$core.Deprecated('Use createReqDescriptor instead')
const CreateReq$json = const {
  '1': 'CreateReq',
  '2': const [
    const {'1': 'offer', '3': 1, '4': 1, '5': 9, '10': 'offer'},
    const {'1': 'joinConfig', '3': 2, '4': 1, '5': 9, '10': 'joinConfig'},
  ],
};

/// Descriptor for `CreateReq`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createReqDescriptor = $convert.base64Decode('CglDcmVhdGVSZXESFAoFb2ZmZXIYASABKAlSBW9mZmVyEh4KCmpvaW5Db25maWcYAiABKAlSCmpvaW5Db25maWc=');
@$core.Deprecated('Use createRespDescriptor instead')
const CreateResp$json = const {
  '1': 'CreateResp',
  '2': const [
    const {'1': 'result', '3': 1, '4': 1, '5': 14, '6': '.SignalResult', '10': 'result'},
    const {'1': 'roomId', '3': 2, '4': 1, '5': 9, '10': 'roomId'},
  ],
};

/// Descriptor for `CreateResp`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createRespDescriptor = $convert.base64Decode('CgpDcmVhdGVSZXNwEiUKBnJlc3VsdBgBIAEoDjINLlNpZ25hbFJlc3VsdFIGcmVzdWx0EhYKBnJvb21JZBgCIAEoCVIGcm9vbUlk');
@$core.Deprecated('Use joinReqDescriptor instead')
const JoinReq$json = const {
  '1': 'JoinReq',
  '2': const [
    const {'1': 'roomId', '3': 1, '4': 1, '5': 9, '10': 'roomId'},
    const {'1': 'userId', '3': 2, '4': 1, '5': 9, '10': 'userId'},
    const {'1': 'offer', '3': 3, '4': 1, '5': 9, '10': 'offer'},
    const {'1': 'joinConfig', '3': 4, '4': 1, '5': 9, '10': 'joinConfig'},
  ],
};

/// Descriptor for `JoinReq`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List joinReqDescriptor = $convert.base64Decode('CgdKb2luUmVxEhYKBnJvb21JZBgBIAEoCVIGcm9vbUlkEhYKBnVzZXJJZBgCIAEoCVIGdXNlcklkEhQKBW9mZmVyGAMgASgJUgVvZmZlchIeCgpqb2luQ29uZmlnGAQgASgJUgpqb2luQ29uZmln');
@$core.Deprecated('Use joinRespDescriptor instead')
const JoinResp$json = const {
  '1': 'JoinResp',
  '2': const [
    const {'1': 'result', '3': 1, '4': 1, '5': 14, '6': '.SignalResult', '10': 'result'},
    const {'1': 'roomId', '3': 2, '4': 1, '5': 9, '10': 'roomId'},
    const {'1': 'answer', '3': 3, '4': 1, '5': 9, '10': 'answer'},
  ],
};

/// Descriptor for `JoinResp`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List joinRespDescriptor = $convert.base64Decode('CghKb2luUmVzcBIlCgZyZXN1bHQYASABKA4yDS5TaWduYWxSZXN1bHRSBnJlc3VsdBIWCgZyb29tSWQYAiABKAlSBnJvb21JZBIWCgZhbnN3ZXIYAyABKAlSBmFuc3dlcg==');
@$core.Deprecated('Use leaveReqDescriptor instead')
const LeaveReq$json = const {
  '1': 'LeaveReq',
  '2': const [
    const {'1': 'roomId', '3': 2, '4': 1, '5': 9, '10': 'roomId'},
  ],
};

/// Descriptor for `LeaveReq`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List leaveReqDescriptor = $convert.base64Decode('CghMZWF2ZVJlcRIWCgZyb29tSWQYAiABKAlSBnJvb21JZA==');
@$core.Deprecated('Use leaveRespDescriptor instead')
const LeaveResp$json = const {
  '1': 'LeaveResp',
  '2': const [
    const {'1': 'result', '3': 1, '4': 1, '5': 14, '6': '.SignalResult', '10': 'result'},
  ],
};

/// Descriptor for `LeaveResp`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List leaveRespDescriptor = $convert.base64Decode('CglMZWF2ZVJlc3ASJQoGcmVzdWx0GAEgASgOMg0uU2lnbmFsUmVzdWx0UgZyZXN1bHQ=');
@$core.Deprecated('Use pushUserJoinDescriptor instead')
const PushUserJoin$json = const {
  '1': 'PushUserJoin',
  '2': const [
    const {'1': 'userId', '3': 1, '4': 1, '5': 9, '10': 'userId'},
  ],
};

/// Descriptor for `PushUserJoin`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pushUserJoinDescriptor = $convert.base64Decode('CgxQdXNoVXNlckpvaW4SFgoGdXNlcklkGAEgASgJUgZ1c2VySWQ=');
@$core.Deprecated('Use pushUserLeaveDescriptor instead')
const PushUserLeave$json = const {
  '1': 'PushUserLeave',
  '2': const [
    const {'1': 'userId', '3': 1, '4': 1, '5': 9, '10': 'userId'},
  ],
};

/// Descriptor for `PushUserLeave`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pushUserLeaveDescriptor = $convert.base64Decode('Cg1QdXNoVXNlckxlYXZlEhYKBnVzZXJJZBgBIAEoCVIGdXNlcklk');
@$core.Deprecated('Use offerReqDescriptor instead')
const OfferReq$json = const {
  '1': 'OfferReq',
  '2': const [
    const {'1': 'offer', '3': 1, '4': 1, '5': 9, '10': 'offer'},
  ],
};

/// Descriptor for `OfferReq`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List offerReqDescriptor = $convert.base64Decode('CghPZmZlclJlcRIUCgVvZmZlchgBIAEoCVIFb2ZmZXI=');
@$core.Deprecated('Use offerRespDescriptor instead')
const OfferResp$json = const {
  '1': 'OfferResp',
  '2': const [
    const {'1': 'answer', '3': 1, '4': 1, '5': 9, '10': 'answer'},
  ],
};

/// Descriptor for `OfferResp`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List offerRespDescriptor = $convert.base64Decode('CglPZmZlclJlc3ASFgoGYW5zd2VyGAEgASgJUgZhbnN3ZXI=');
@$core.Deprecated('Use pushOfferDescriptor instead')
const PushOffer$json = const {
  '1': 'PushOffer',
  '2': const [
    const {'1': 'offer', '3': 1, '4': 1, '5': 9, '10': 'offer'},
  ],
};

/// Descriptor for `PushOffer`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pushOfferDescriptor = $convert.base64Decode('CglQdXNoT2ZmZXISFAoFb2ZmZXIYASABKAlSBW9mZmVy');
@$core.Deprecated('Use answerMsgDescriptor instead')
const AnswerMsg$json = const {
  '1': 'AnswerMsg',
  '2': const [
    const {'1': 'answer', '3': 1, '4': 1, '5': 9, '10': 'answer'},
  ],
};

/// Descriptor for `AnswerMsg`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List answerMsgDescriptor = $convert.base64Decode('CglBbnN3ZXJNc2cSFgoGYW5zd2VyGAEgASgJUgZhbnN3ZXI=');
@$core.Deprecated('Use pushUserAnswerDescriptor instead')
const PushUserAnswer$json = const {
  '1': 'PushUserAnswer',
  '2': const [
    const {'1': 'answer', '3': 1, '4': 1, '5': 9, '10': 'answer'},
  ],
};

/// Descriptor for `PushUserAnswer`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pushUserAnswerDescriptor = $convert.base64Decode('Cg5QdXNoVXNlckFuc3dlchIWCgZhbnN3ZXIYASABKAlSBmFuc3dlcg==');
@$core.Deprecated('Use trickleMsgDescriptor instead')
const TrickleMsg$json = const {
  '1': 'TrickleMsg',
  '2': const [
    const {'1': 'trickle', '3': 1, '4': 1, '5': 9, '10': 'trickle'},
  ],
};

/// Descriptor for `TrickleMsg`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List trickleMsgDescriptor = $convert.base64Decode('CgpUcmlja2xlTXNnEhgKB3RyaWNrbGUYASABKAlSB3RyaWNrbGU=');
@$core.Deprecated('Use messageReqDescriptor instead')
const MessageReq$json = const {
  '1': 'MessageReq',
  '2': const [
    const {'1': 'msg', '3': 1, '4': 1, '5': 9, '10': 'msg'},
  ],
};

/// Descriptor for `MessageReq`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List messageReqDescriptor = $convert.base64Decode('CgpNZXNzYWdlUmVxEhAKA21zZxgBIAEoCVIDbXNn');
@$core.Deprecated('Use messageRespDescriptor instead')
const MessageResp$json = const {
  '1': 'MessageResp',
  '2': const [
    const {'1': 'result', '3': 1, '4': 1, '5': 9, '10': 'result'},
  ],
};

/// Descriptor for `MessageResp`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List messageRespDescriptor = $convert.base64Decode('CgtNZXNzYWdlUmVzcBIWCgZyZXN1bHQYASABKAlSBnJlc3VsdA==');
@$core.Deprecated('Use callReqDescriptor instead')
const CallReq$json = const {
  '1': 'CallReq',
  '2': const [
    const {'1': 'callId', '3': 1, '4': 1, '5': 9, '10': 'callId'},
    const {'1': 'targetId', '3': 2, '4': 1, '5': 9, '10': 'targetId'},
  ],
};

/// Descriptor for `CallReq`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List callReqDescriptor = $convert.base64Decode('CgdDYWxsUmVxEhYKBmNhbGxJZBgBIAEoCVIGY2FsbElkEhoKCHRhcmdldElkGAIgASgJUgh0YXJnZXRJZA==');
@$core.Deprecated('Use callRespDescriptor instead')
const CallResp$json = const {
  '1': 'CallResp',
  '2': const [
    const {'1': 'result', '3': 1, '4': 1, '5': 14, '6': '.SignalResult', '10': 'result'},
    const {'1': 'roomId', '3': 2, '4': 1, '5': 9, '10': 'roomId'},
  ],
};

/// Descriptor for `CallResp`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List callRespDescriptor = $convert.base64Decode('CghDYWxsUmVzcBIlCgZyZXN1bHQYASABKA4yDS5TaWduYWxSZXN1bHRSBnJlc3VsdBIWCgZyb29tSWQYAiABKAlSBnJvb21JZA==');
@$core.Deprecated('Use pushCallDescriptor instead')
const PushCall$json = const {
  '1': 'PushCall',
  '2': const [
    const {'1': 'callId', '3': 1, '4': 1, '5': 9, '10': 'callId'},
    const {'1': 'targetId', '3': 2, '4': 1, '5': 9, '10': 'targetId'},
    const {'1': 'roomId', '3': 3, '4': 1, '5': 9, '10': 'roomId'},
  ],
};

/// Descriptor for `PushCall`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pushCallDescriptor = $convert.base64Decode('CghQdXNoQ2FsbBIWCgZjYWxsSWQYASABKAlSBmNhbGxJZBIaCgh0YXJnZXRJZBgCIAEoCVIIdGFyZ2V0SWQSFgoGcm9vbUlkGAMgASgJUgZyb29tSWQ=');
@$core.Deprecated('Use acceptReqDescriptor instead')
const AcceptReq$json = const {
  '1': 'AcceptReq',
  '2': const [
    const {'1': 'callId', '3': 1, '4': 1, '5': 9, '10': 'callId'},
    const {'1': 'targetId', '3': 2, '4': 1, '5': 9, '10': 'targetId'},
    const {'1': 'roomId', '3': 3, '4': 1, '5': 9, '10': 'roomId'},
  ],
};

/// Descriptor for `AcceptReq`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List acceptReqDescriptor = $convert.base64Decode('CglBY2NlcHRSZXESFgoGY2FsbElkGAEgASgJUgZjYWxsSWQSGgoIdGFyZ2V0SWQYAiABKAlSCHRhcmdldElkEhYKBnJvb21JZBgDIAEoCVIGcm9vbUlk');
@$core.Deprecated('Use acceptRespDescriptor instead')
const AcceptResp$json = const {
  '1': 'AcceptResp',
  '2': const [
    const {'1': 'result', '3': 1, '4': 1, '5': 14, '6': '.SignalResult', '10': 'result'},
    const {'1': 'roomId', '3': 2, '4': 1, '5': 9, '10': 'roomId'},
  ],
};

/// Descriptor for `AcceptResp`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List acceptRespDescriptor = $convert.base64Decode('CgpBY2NlcHRSZXNwEiUKBnJlc3VsdBgBIAEoDjINLlNpZ25hbFJlc3VsdFIGcmVzdWx0EhYKBnJvb21JZBgCIAEoCVIGcm9vbUlk');
@$core.Deprecated('Use callResultDescriptor instead')
const CallResult$json = const {
  '1': 'CallResult',
  '2': const [
    const {'1': 'callId', '3': 1, '4': 1, '5': 9, '10': 'callId'},
    const {'1': 'targetId', '3': 2, '4': 1, '5': 9, '10': 'targetId'},
    const {'1': 'roomId', '3': 3, '4': 1, '5': 9, '10': 'roomId'},
    const {'1': 'result', '3': 5, '4': 1, '5': 14, '6': '.SignalResult', '10': 'result'},
  ],
};

/// Descriptor for `CallResult`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List callResultDescriptor = $convert.base64Decode('CgpDYWxsUmVzdWx0EhYKBmNhbGxJZBgBIAEoCVIGY2FsbElkEhoKCHRhcmdldElkGAIgASgJUgh0YXJnZXRJZBIWCgZyb29tSWQYAyABKAlSBnJvb21JZBIlCgZyZXN1bHQYBSABKA4yDS5TaWduYWxSZXN1bHRSBnJlc3VsdA==');
@$core.Deprecated('Use rejectReqDescriptor instead')
const RejectReq$json = const {
  '1': 'RejectReq',
  '2': const [
    const {'1': 'callId', '3': 1, '4': 1, '5': 9, '10': 'callId'},
    const {'1': 'targetId', '3': 2, '4': 1, '5': 9, '10': 'targetId'},
    const {'1': 'roomId', '3': 3, '4': 1, '5': 9, '10': 'roomId'},
  ],
};

/// Descriptor for `RejectReq`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List rejectReqDescriptor = $convert.base64Decode('CglSZWplY3RSZXESFgoGY2FsbElkGAEgASgJUgZjYWxsSWQSGgoIdGFyZ2V0SWQYAiABKAlSCHRhcmdldElkEhYKBnJvb21JZBgDIAEoCVIGcm9vbUlk');
@$core.Deprecated('Use rejectRespDescriptor instead')
const RejectResp$json = const {
  '1': 'RejectResp',
  '2': const [
    const {'1': 'result', '3': 1, '4': 1, '5': 14, '6': '.SignalResult', '10': 'result'},
  ],
};

/// Descriptor for `RejectResp`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List rejectRespDescriptor = $convert.base64Decode('CgpSZWplY3RSZXNwEiUKBnJlc3VsdBgBIAEoDjINLlNpZ25hbFJlc3VsdFIGcmVzdWx0');
@$core.Deprecated('Use hangupReqDescriptor instead')
const HangupReq$json = const {
  '1': 'HangupReq',
  '2': const [
    const {'1': 'callId', '3': 1, '4': 1, '5': 9, '10': 'callId'},
    const {'1': 'targetId', '3': 2, '4': 1, '5': 9, '10': 'targetId'},
    const {'1': 'roomId', '3': 3, '4': 1, '5': 9, '10': 'roomId'},
  ],
};

/// Descriptor for `HangupReq`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List hangupReqDescriptor = $convert.base64Decode('CglIYW5ndXBSZXESFgoGY2FsbElkGAEgASgJUgZjYWxsSWQSGgoIdGFyZ2V0SWQYAiABKAlSCHRhcmdldElkEhYKBnJvb21JZBgDIAEoCVIGcm9vbUlk');
@$core.Deprecated('Use hangupRespDescriptor instead')
const HangupResp$json = const {
  '1': 'HangupResp',
  '2': const [
    const {'1': 'result', '3': 1, '4': 1, '5': 14, '6': '.SignalResult', '10': 'result'},
  ],
};

/// Descriptor for `HangupResp`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List hangupRespDescriptor = $convert.base64Decode('CgpIYW5ndXBSZXNwEiUKBnJlc3VsdBgBIAEoDjINLlNpZ25hbFJlc3VsdFIGcmVzdWx0');
@$core.Deprecated('Use pushHangupDescriptor instead')
const PushHangup$json = const {
  '1': 'PushHangup',
  '2': const [
    const {'1': 'callId', '3': 1, '4': 1, '5': 9, '10': 'callId'},
    const {'1': 'targetId', '3': 2, '4': 1, '5': 9, '10': 'targetId'},
    const {'1': 'roomId', '3': 3, '4': 1, '5': 9, '10': 'roomId'},
  ],
};

/// Descriptor for `PushHangup`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pushHangupDescriptor = $convert.base64Decode('CgpQdXNoSGFuZ3VwEhYKBmNhbGxJZBgBIAEoCVIGY2FsbElkEhoKCHRhcmdldElkGAIgASgJUgh0YXJnZXRJZBIWCgZyb29tSWQYAyABKAlSBnJvb21JZA==');
