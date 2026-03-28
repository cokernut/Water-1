///
//  Generated code. Do not modify.
//  source: common.proto
//
// @dart = 2.12
// ignore_for_file: annotate_overrides,camel_case_types,constant_identifier_names,deprecated_member_use_from_same_package,directives_ordering,library_prefixes,non_constant_identifier_names,prefer_final_fields,return_of_invalid_type,unnecessary_const,unnecessary_import,unnecessary_this,unused_import,unused_shown_name

import 'dart:core' as $core;
import 'dart:convert' as $convert;
import 'dart:typed_data' as $typed_data;
@$core.Deprecated('Use moduleDescriptor instead')
const Module$json = const {
  '1': 'Module',
  '2': const [
    const {'1': 'IdHeartbeat', '2': 0},
    const {'1': 'IdError', '2': 1},
    const {'1': 'IdChat', '2': 2},
    const {'1': 'IdFriend', '2': 3},
  ],
};

/// Descriptor for `Module`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List moduleDescriptor = $convert.base64Decode('CgZNb2R1bGUSDwoLSWRIZWFydGJlYXQQABILCgdJZEVycm9yEAESCgoGSWRDaGF0EAISDAoISWRGcmllbmQQAw==');
@$core.Deprecated('Use commonDescriptor instead')
const Common$json = const {
  '1': 'Common',
  '2': const [
    const {'1': 'moduleId', '3': 1, '4': 1, '5': 13, '10': 'moduleId'},
    const {'1': 'protocolId', '3': 2, '4': 1, '5': 13, '10': 'protocolId'},
    const {'1': 'reqId', '3': 3, '4': 1, '5': 13, '10': 'reqId'},
    const {'1': 'time', '3': 4, '4': 1, '5': 9, '10': 'time'},
    const {'1': 'data', '3': 5, '4': 1, '5': 12, '10': 'data'},
  ],
};

/// Descriptor for `Common`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List commonDescriptor = $convert.base64Decode('CgZDb21tb24SGgoIbW9kdWxlSWQYASABKA1SCG1vZHVsZUlkEh4KCnByb3RvY29sSWQYAiABKA1SCnByb3RvY29sSWQSFAoFcmVxSWQYAyABKA1SBXJlcUlkEhIKBHRpbWUYBCABKAlSBHRpbWUSEgoEZGF0YRgFIAEoDFIEZGF0YQ==');
@$core.Deprecated('Use emptyDescriptor instead')
const Empty$json = const {
  '1': 'Empty',
};

/// Descriptor for `Empty`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List emptyDescriptor = $convert.base64Decode('CgVFbXB0eQ==');
