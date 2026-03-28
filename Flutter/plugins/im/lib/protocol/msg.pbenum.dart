///
//  Generated code. Do not modify.
//  source: msg.proto
//
// @dart = 2.12
// ignore_for_file: annotate_overrides,camel_case_types,constant_identifier_names,directives_ordering,library_prefixes,non_constant_identifier_names,prefer_final_fields,return_of_invalid_type,unnecessary_const,unnecessary_import,unnecessary_this,unused_import,unused_shown_name

// ignore_for_file: UNDEFINED_SHOWN_NAME
import 'dart:core' as $core;
import 'package:protobuf/protobuf.dart' as $pb;

class Msg extends $pb.ProtobufEnum {
  static const Msg IdSendMsgReq = Msg._(0, const $core.bool.fromEnvironment('protobuf.omit_enum_names') ? '' : 'IdSendMsgReq');
  static const Msg IdSendMsgResp = Msg._(1, const $core.bool.fromEnvironment('protobuf.omit_enum_names') ? '' : 'IdSendMsgResp');
  static const Msg IdPushMsg = Msg._(2, const $core.bool.fromEnvironment('protobuf.omit_enum_names') ? '' : 'IdPushMsg');

  static const $core.List<Msg> values = <Msg> [
    IdSendMsgReq,
    IdSendMsgResp,
    IdPushMsg,
  ];

  static final $core.Map<$core.int, Msg> _byValue = $pb.ProtobufEnum.initByValue(values);
  static Msg? valueOf($core.int value) => _byValue[value];

  const Msg._($core.int v, $core.String n) : super(v, n);
}

