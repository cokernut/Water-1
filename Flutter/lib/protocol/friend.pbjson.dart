///
//  Generated code. Do not modify.
//  source: friend.proto
//
// @dart = 2.12
// ignore_for_file: annotate_overrides,camel_case_types,constant_identifier_names,deprecated_member_use_from_same_package,directives_ordering,library_prefixes,non_constant_identifier_names,prefer_final_fields,return_of_invalid_type,unnecessary_const,unnecessary_import,unnecessary_this,unused_import,unused_shown_name

import 'dart:core' as $core;
import 'dart:convert' as $convert;
import 'dart:typed_data' as $typed_data;
@$core.Deprecated('Use friendDescriptor instead')
const Friend$json = const {
  '1': 'Friend',
  '2': const [
    const {'1': 'IdPushAddFriend', '2': 0},
    const {'1': 'IdPushAgreeFriend', '2': 1},
  ],
};

/// Descriptor for `Friend`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List friendDescriptor = $convert.base64Decode('CgZGcmllbmQSEwoPSWRQdXNoQWRkRnJpZW5kEAASFQoRSWRQdXNoQWdyZWVGcmllbmQQAQ==');
@$core.Deprecated('Use pushAddFriendDescriptor instead')
const PushAddFriend$json = const {
  '1': 'PushAddFriend',
  '2': const [
    const {'1': 'userId', '3': 1, '4': 1, '5': 5, '10': 'userId'},
    const {'1': 'username', '3': 2, '4': 1, '5': 9, '10': 'username'},
  ],
};

/// Descriptor for `PushAddFriend`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pushAddFriendDescriptor = $convert.base64Decode('Cg1QdXNoQWRkRnJpZW5kEhYKBnVzZXJJZBgBIAEoBVIGdXNlcklkEhoKCHVzZXJuYW1lGAIgASgJUgh1c2VybmFtZQ==');
@$core.Deprecated('Use pushAgreeFriendDescriptor instead')
const PushAgreeFriend$json = const {
  '1': 'PushAgreeFriend',
  '2': const [
    const {'1': 'userId', '3': 1, '4': 1, '5': 5, '10': 'userId'},
    const {'1': 'username', '3': 2, '4': 1, '5': 9, '10': 'username'},
  ],
};

/// Descriptor for `PushAgreeFriend`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pushAgreeFriendDescriptor = $convert.base64Decode('Cg9QdXNoQWdyZWVGcmllbmQSFgoGdXNlcklkGAEgASgFUgZ1c2VySWQSGgoIdXNlcm5hbWUYAiABKAlSCHVzZXJuYW1l');
