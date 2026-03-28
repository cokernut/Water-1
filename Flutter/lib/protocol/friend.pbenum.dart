///
//  Generated code. Do not modify.
//  source: friend.proto
//
// @dart = 2.12
// ignore_for_file: annotate_overrides,camel_case_types,constant_identifier_names,directives_ordering,library_prefixes,non_constant_identifier_names,prefer_final_fields,return_of_invalid_type,unnecessary_const,unnecessary_import,unnecessary_this,unused_import,unused_shown_name

// ignore_for_file: UNDEFINED_SHOWN_NAME
import 'dart:core' as $core;
import 'package:protobuf/protobuf.dart' as $pb;

class Friend extends $pb.ProtobufEnum {
  static const Friend IdPushAddFriend = Friend._(0, const $core.bool.fromEnvironment('protobuf.omit_enum_names') ? '' : 'IdPushAddFriend');
  static const Friend IdPushAgreeFriend = Friend._(1, const $core.bool.fromEnvironment('protobuf.omit_enum_names') ? '' : 'IdPushAgreeFriend');

  static const $core.List<Friend> values = <Friend> [
    IdPushAddFriend,
    IdPushAgreeFriend,
  ];

  static final $core.Map<$core.int, Friend> _byValue = $pb.ProtobufEnum.initByValue(values);
  static Friend? valueOf($core.int value) => _byValue[value];

  const Friend._($core.int v, $core.String n) : super(v, n);
}

