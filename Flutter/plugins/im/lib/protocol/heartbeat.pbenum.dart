///
//  Generated code. Do not modify.
//  source: heartbeat.proto
//
// @dart = 2.12
// ignore_for_file: annotate_overrides,camel_case_types,constant_identifier_names,directives_ordering,library_prefixes,non_constant_identifier_names,prefer_final_fields,return_of_invalid_type,unnecessary_const,unnecessary_import,unnecessary_this,unused_import,unused_shown_name

// ignore_for_file: UNDEFINED_SHOWN_NAME
import 'dart:core' as $core;
import 'package:protobuf/protobuf.dart' as $pb;

class Heartbeat extends $pb.ProtobufEnum {
  static const Heartbeat IdReq = Heartbeat._(0, const $core.bool.fromEnvironment('protobuf.omit_enum_names') ? '' : 'IdReq');
  static const Heartbeat IdResp = Heartbeat._(1, const $core.bool.fromEnvironment('protobuf.omit_enum_names') ? '' : 'IdResp');

  static const $core.List<Heartbeat> values = <Heartbeat> [
    IdReq,
    IdResp,
  ];

  static final $core.Map<$core.int, Heartbeat> _byValue = $pb.ProtobufEnum.initByValue(values);
  static Heartbeat? valueOf($core.int value) => _byValue[value];

  const Heartbeat._($core.int v, $core.String n) : super(v, n);
}

