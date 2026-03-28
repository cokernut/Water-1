///
//  Generated code. Do not modify.
//  source: msg.proto
//
// @dart = 2.12
// ignore_for_file: annotate_overrides,camel_case_types,constant_identifier_names,deprecated_member_use_from_same_package,directives_ordering,library_prefixes,non_constant_identifier_names,prefer_final_fields,return_of_invalid_type,unnecessary_const,unnecessary_import,unnecessary_this,unused_import,unused_shown_name

import 'dart:core' as $core;
import 'dart:convert' as $convert;
import 'dart:typed_data' as $typed_data;
@$core.Deprecated('Use msgDescriptor instead')
const Msg$json = const {
  '1': 'Msg',
  '2': const [
    const {'1': 'IdSendMsgReq', '2': 0},
    const {'1': 'IdSendMsgResp', '2': 1},
    const {'1': 'IdPushMsg', '2': 2},
  ],
};

/// Descriptor for `Msg`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List msgDescriptor = $convert.base64Decode('CgNNc2cSEAoMSWRTZW5kTXNnUmVxEAASEQoNSWRTZW5kTXNnUmVzcBABEg0KCUlkUHVzaE1zZxAC');
@$core.Deprecated('Use sendMsgReqDescriptor instead')
const SendMsgReq$json = const {
  '1': 'SendMsgReq',
  '2': const [
    const {'1': 'sendId', '3': 1, '4': 1, '5': 9, '10': 'sendId'},
    const {'1': 'targetId', '3': 2, '4': 1, '5': 9, '10': 'targetId'},
    const {'1': 'messageType', '3': 3, '4': 1, '5': 5, '10': 'messageType'},
    const {'1': 'content', '3': 4, '4': 1, '5': 9, '10': 'content'},
    const {'1': 'extend', '3': 5, '4': 1, '5': 9, '10': 'extend'},
  ],
};

/// Descriptor for `SendMsgReq`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List sendMsgReqDescriptor = $convert.base64Decode('CgpTZW5kTXNnUmVxEhYKBnNlbmRJZBgBIAEoCVIGc2VuZElkEhoKCHRhcmdldElkGAIgASgJUgh0YXJnZXRJZBIgCgttZXNzYWdlVHlwZRgDIAEoBVILbWVzc2FnZVR5cGUSGAoHY29udGVudBgEIAEoCVIHY29udGVudBIWCgZleHRlbmQYBSABKAlSBmV4dGVuZA==');
@$core.Deprecated('Use sendMsgRespDescriptor instead')
const SendMsgResp$json = const {
  '1': 'SendMsgResp',
  '2': const [
    const {'1': 'messageId', '3': 1, '4': 1, '5': 9, '10': 'messageId'},
  ],
};

/// Descriptor for `SendMsgResp`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List sendMsgRespDescriptor = $convert.base64Decode('CgtTZW5kTXNnUmVzcBIcCgltZXNzYWdlSWQYASABKAlSCW1lc3NhZ2VJZA==');
@$core.Deprecated('Use pushMsgDescriptor instead')
const PushMsg$json = const {
  '1': 'PushMsg',
  '2': const [
    const {'1': 'sendId', '3': 1, '4': 1, '5': 9, '10': 'sendId'},
    const {'1': 'targetId', '3': 2, '4': 1, '5': 9, '10': 'targetId'},
    const {'1': 'messageId', '3': 3, '4': 1, '5': 9, '10': 'messageId'},
    const {'1': 'messageType', '3': 4, '4': 1, '5': 5, '10': 'messageType'},
    const {'1': 'content', '3': 5, '4': 1, '5': 9, '10': 'content'},
    const {'1': 'extend', '3': 6, '4': 1, '5': 9, '10': 'extend'},
    const {'1': 'time', '3': 7, '4': 1, '5': 9, '10': 'time'},
  ],
};

/// Descriptor for `PushMsg`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pushMsgDescriptor = $convert.base64Decode('CgdQdXNoTXNnEhYKBnNlbmRJZBgBIAEoCVIGc2VuZElkEhoKCHRhcmdldElkGAIgASgJUgh0YXJnZXRJZBIcCgltZXNzYWdlSWQYAyABKAlSCW1lc3NhZ2VJZBIgCgttZXNzYWdlVHlwZRgEIAEoBVILbWVzc2FnZVR5cGUSGAoHY29udGVudBgFIAEoCVIHY29udGVudBIWCgZleHRlbmQYBiABKAlSBmV4dGVuZBISCgR0aW1lGAcgASgJUgR0aW1l');
