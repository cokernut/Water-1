///
//  Generated code. Do not modify.
//  source: error.proto
//
// @dart = 2.12
// ignore_for_file: annotate_overrides,camel_case_types,constant_identifier_names,directives_ordering,library_prefixes,non_constant_identifier_names,prefer_final_fields,return_of_invalid_type,unnecessary_const,unnecessary_import,unnecessary_this,unused_import,unused_shown_name

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

export 'error.pbenum.dart';

class ErrorMsg extends $pb.GeneratedMessage {
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(const $core.bool.fromEnvironment('protobuf.omit_message_names') ? '' : 'ErrorMsg', createEmptyInstance: create)
    ..a<$core.int>(1, const $core.bool.fromEnvironment('protobuf.omit_field_names') ? '' : 'code', $pb.PbFieldType.OU3)
    ..a<$core.int>(2, const $core.bool.fromEnvironment('protobuf.omit_field_names') ? '' : 'reqModuleId', $pb.PbFieldType.OU3, protoName: 'reqModuleId')
    ..a<$core.int>(3, const $core.bool.fromEnvironment('protobuf.omit_field_names') ? '' : 'reqMessageId', $pb.PbFieldType.OU3, protoName: 'reqMessageId')
    ..hasRequiredFields = false
  ;

  ErrorMsg._() : super();
  factory ErrorMsg({
    $core.int? code,
    $core.int? reqModuleId,
    $core.int? reqMessageId,
  }) {
    final _result = create();
    if (code != null) {
      _result.code = code;
    }
    if (reqModuleId != null) {
      _result.reqModuleId = reqModuleId;
    }
    if (reqMessageId != null) {
      _result.reqMessageId = reqMessageId;
    }
    return _result;
  }
  factory ErrorMsg.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory ErrorMsg.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  ErrorMsg clone() => ErrorMsg()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  ErrorMsg copyWith(void Function(ErrorMsg) updates) => super.copyWith((message) => updates(message as ErrorMsg)) as ErrorMsg; // ignore: deprecated_member_use
  $pb.BuilderInfo get info_ => _i;
  @$core.pragma('dart2js:noInline')
  static ErrorMsg create() => ErrorMsg._();
  ErrorMsg createEmptyInstance() => create();
  static $pb.PbList<ErrorMsg> createRepeated() => $pb.PbList<ErrorMsg>();
  @$core.pragma('dart2js:noInline')
  static ErrorMsg getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ErrorMsg>(create);
  static ErrorMsg? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get code => $_getIZ(0);
  @$pb.TagNumber(1)
  set code($core.int v) { $_setUnsignedInt32(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasCode() => $_has(0);
  @$pb.TagNumber(1)
  void clearCode() => clearField(1);

  @$pb.TagNumber(2)
  $core.int get reqModuleId => $_getIZ(1);
  @$pb.TagNumber(2)
  set reqModuleId($core.int v) { $_setUnsignedInt32(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasReqModuleId() => $_has(1);
  @$pb.TagNumber(2)
  void clearReqModuleId() => clearField(2);

  @$pb.TagNumber(3)
  $core.int get reqMessageId => $_getIZ(2);
  @$pb.TagNumber(3)
  set reqMessageId($core.int v) { $_setUnsignedInt32(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasReqMessageId() => $_has(2);
  @$pb.TagNumber(3)
  void clearReqMessageId() => clearField(3);
}

