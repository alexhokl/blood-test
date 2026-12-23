// This is a generated file - do not edit.
//
// Generated from bloodtest/v1/result_service.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;

import 'types.pb.dart' as $1;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class AddResultRequest extends $pb.GeneratedMessage {
  factory AddResultRequest({
    $fixnum.Int64? reportId,
    $1.Result? result,
  }) {
    final result$ = AddResultRequest._();
    if (reportId != null) result$.reportId = reportId;
    if (result != null) result$.result = result;
    return result$;
  }

  AddResultRequest._();

  factory AddResultRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AddResultRequest()..mergeFromBuffer(data, registry);
  factory AddResultRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AddResultRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AddResultRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'bloodtest.v1'),
      createEmptyInstance: AddResultRequest.$_createMessage)
    ..a<$fixnum.Int64>(
        1, _omitFieldNames ? '' : 'reportId', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOM<$1.Result>(2, _omitFieldNames ? '' : 'result',
        subBuilder: $1.Result.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AddResultRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AddResultRequest copyWith(void Function(AddResultRequest) updates) =>
      super.copyWith((message) => updates(message as AddResultRequest))
          as AddResultRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use AddResultRequest() / AddResultRequest.new instead')
  static AddResultRequest create() => AddResultRequest._();
  static $pb.GeneratedMessage $_createMessage() => AddResultRequest._();
  @$core.override
  AddResultRequest createEmptyInstance() => AddResultRequest._();
  @$core.pragma('dart2js:noInline')
  static AddResultRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<AddResultRequest>(
          AddResultRequest.$_createMessage);
  static AddResultRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get reportId => $_getI64(0);
  @$pb.TagNumber(1)
  set reportId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasReportId() => $_has(0);
  @$pb.TagNumber(1)
  void clearReportId() => $_clearField(1);

  @$pb.TagNumber(2)
  $1.Result get result => $_getN(1);
  @$pb.TagNumber(2)
  set result($1.Result value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasResult() => $_has(1);
  @$pb.TagNumber(2)
  void clearResult() => $_clearField(2);
  @$pb.TagNumber(2)
  $1.Result ensureResult() => $_ensure(1);
}

class AddResultResponse extends $pb.GeneratedMessage {
  factory AddResultResponse({
    $1.Result? result,
  }) {
    final result$ = AddResultResponse._();
    if (result != null) result$.result = result;
    return result$;
  }

  AddResultResponse._();

  factory AddResultResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AddResultResponse()..mergeFromBuffer(data, registry);
  factory AddResultResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AddResultResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AddResultResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'bloodtest.v1'),
      createEmptyInstance: AddResultResponse.$_createMessage)
    ..aOM<$1.Result>(1, _omitFieldNames ? '' : 'result',
        subBuilder: $1.Result.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AddResultResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AddResultResponse copyWith(void Function(AddResultResponse) updates) =>
      super.copyWith((message) => updates(message as AddResultResponse))
          as AddResultResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use AddResultResponse() / AddResultResponse.new instead')
  static AddResultResponse create() => AddResultResponse._();
  static $pb.GeneratedMessage $_createMessage() => AddResultResponse._();
  @$core.override
  AddResultResponse createEmptyInstance() => AddResultResponse._();
  @$core.pragma('dart2js:noInline')
  static AddResultResponse getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<AddResultResponse>(
          AddResultResponse.$_createMessage);
  static AddResultResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $1.Result get result => $_getN(0);
  @$pb.TagNumber(1)
  set result($1.Result value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasResult() => $_has(0);
  @$pb.TagNumber(1)
  void clearResult() => $_clearField(1);
  @$pb.TagNumber(1)
  $1.Result ensureResult() => $_ensure(0);
}

class GetResultRequest extends $pb.GeneratedMessage {
  factory GetResultRequest({
    $fixnum.Int64? id,
  }) {
    final result = GetResultRequest._();
    if (id != null) result.id = id;
    return result;
  }

  GetResultRequest._();

  factory GetResultRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetResultRequest()..mergeFromBuffer(data, registry);
  factory GetResultRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetResultRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetResultRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'bloodtest.v1'),
      createEmptyInstance: GetResultRequest.$_createMessage)
    ..a<$fixnum.Int64>(1, _omitFieldNames ? '' : 'id', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetResultRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetResultRequest copyWith(void Function(GetResultRequest) updates) =>
      super.copyWith((message) => updates(message as GetResultRequest))
          as GetResultRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use GetResultRequest() / GetResultRequest.new instead')
  static GetResultRequest create() => GetResultRequest._();
  static $pb.GeneratedMessage $_createMessage() => GetResultRequest._();
  @$core.override
  GetResultRequest createEmptyInstance() => GetResultRequest._();
  @$core.pragma('dart2js:noInline')
  static GetResultRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<GetResultRequest>(
          GetResultRequest.$_createMessage);
  static GetResultRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);
}

class GetResultResponse extends $pb.GeneratedMessage {
  factory GetResultResponse({
    $1.Result? result,
  }) {
    final result$ = GetResultResponse._();
    if (result != null) result$.result = result;
    return result$;
  }

  GetResultResponse._();

  factory GetResultResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetResultResponse()..mergeFromBuffer(data, registry);
  factory GetResultResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetResultResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetResultResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'bloodtest.v1'),
      createEmptyInstance: GetResultResponse.$_createMessage)
    ..aOM<$1.Result>(1, _omitFieldNames ? '' : 'result',
        subBuilder: $1.Result.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetResultResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetResultResponse copyWith(void Function(GetResultResponse) updates) =>
      super.copyWith((message) => updates(message as GetResultResponse))
          as GetResultResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use GetResultResponse() / GetResultResponse.new instead')
  static GetResultResponse create() => GetResultResponse._();
  static $pb.GeneratedMessage $_createMessage() => GetResultResponse._();
  @$core.override
  GetResultResponse createEmptyInstance() => GetResultResponse._();
  @$core.pragma('dart2js:noInline')
  static GetResultResponse getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<GetResultResponse>(
          GetResultResponse.$_createMessage);
  static GetResultResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $1.Result get result => $_getN(0);
  @$pb.TagNumber(1)
  set result($1.Result value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasResult() => $_has(0);
  @$pb.TagNumber(1)
  void clearResult() => $_clearField(1);
  @$pb.TagNumber(1)
  $1.Result ensureResult() => $_ensure(0);
}

class UpdateResultRequest extends $pb.GeneratedMessage {
  factory UpdateResultRequest({
    $1.Result? result,
  }) {
    final result$ = UpdateResultRequest._();
    if (result != null) result$.result = result;
    return result$;
  }

  UpdateResultRequest._();

  factory UpdateResultRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateResultRequest()..mergeFromBuffer(data, registry);
  factory UpdateResultRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateResultRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateResultRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'bloodtest.v1'),
      createEmptyInstance: UpdateResultRequest.$_createMessage)
    ..aOM<$1.Result>(1, _omitFieldNames ? '' : 'result',
        subBuilder: $1.Result.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateResultRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateResultRequest copyWith(void Function(UpdateResultRequest) updates) =>
      super.copyWith((message) => updates(message as UpdateResultRequest))
          as UpdateResultRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use UpdateResultRequest() / UpdateResultRequest.new instead')
  static UpdateResultRequest create() => UpdateResultRequest._();
  static $pb.GeneratedMessage $_createMessage() => UpdateResultRequest._();
  @$core.override
  UpdateResultRequest createEmptyInstance() => UpdateResultRequest._();
  @$core.pragma('dart2js:noInline')
  static UpdateResultRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateResultRequest>(
          UpdateResultRequest.$_createMessage);
  static UpdateResultRequest? _defaultInstance;

  /// Result carries the id of the result to update and its new fields.
  @$pb.TagNumber(1)
  $1.Result get result => $_getN(0);
  @$pb.TagNumber(1)
  set result($1.Result value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasResult() => $_has(0);
  @$pb.TagNumber(1)
  void clearResult() => $_clearField(1);
  @$pb.TagNumber(1)
  $1.Result ensureResult() => $_ensure(0);
}

class UpdateResultResponse extends $pb.GeneratedMessage {
  factory UpdateResultResponse({
    $1.Result? result,
  }) {
    final result$ = UpdateResultResponse._();
    if (result != null) result$.result = result;
    return result$;
  }

  UpdateResultResponse._();

  factory UpdateResultResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateResultResponse()..mergeFromBuffer(data, registry);
  factory UpdateResultResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateResultResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateResultResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'bloodtest.v1'),
      createEmptyInstance: UpdateResultResponse.$_createMessage)
    ..aOM<$1.Result>(1, _omitFieldNames ? '' : 'result',
        subBuilder: $1.Result.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateResultResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateResultResponse copyWith(void Function(UpdateResultResponse) updates) =>
      super.copyWith((message) => updates(message as UpdateResultResponse))
          as UpdateResultResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UpdateResultResponse() / UpdateResultResponse.new instead')
  static UpdateResultResponse create() => UpdateResultResponse._();
  static $pb.GeneratedMessage $_createMessage() => UpdateResultResponse._();
  @$core.override
  UpdateResultResponse createEmptyInstance() => UpdateResultResponse._();
  @$core.pragma('dart2js:noInline')
  static UpdateResultResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateResultResponse>(
          UpdateResultResponse.$_createMessage);
  static UpdateResultResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $1.Result get result => $_getN(0);
  @$pb.TagNumber(1)
  set result($1.Result value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasResult() => $_has(0);
  @$pb.TagNumber(1)
  void clearResult() => $_clearField(1);
  @$pb.TagNumber(1)
  $1.Result ensureResult() => $_ensure(0);
}

class DeleteResultRequest extends $pb.GeneratedMessage {
  factory DeleteResultRequest({
    $fixnum.Int64? id,
  }) {
    final result = DeleteResultRequest._();
    if (id != null) result.id = id;
    return result;
  }

  DeleteResultRequest._();

  factory DeleteResultRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteResultRequest()..mergeFromBuffer(data, registry);
  factory DeleteResultRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteResultRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeleteResultRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'bloodtest.v1'),
      createEmptyInstance: DeleteResultRequest.$_createMessage)
    ..a<$fixnum.Int64>(1, _omitFieldNames ? '' : 'id', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteResultRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteResultRequest copyWith(void Function(DeleteResultRequest) updates) =>
      super.copyWith((message) => updates(message as DeleteResultRequest))
          as DeleteResultRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use DeleteResultRequest() / DeleteResultRequest.new instead')
  static DeleteResultRequest create() => DeleteResultRequest._();
  static $pb.GeneratedMessage $_createMessage() => DeleteResultRequest._();
  @$core.override
  DeleteResultRequest createEmptyInstance() => DeleteResultRequest._();
  @$core.pragma('dart2js:noInline')
  static DeleteResultRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeleteResultRequest>(
          DeleteResultRequest.$_createMessage);
  static DeleteResultRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);
}

class DeleteResultResponse extends $pb.GeneratedMessage {
  factory DeleteResultResponse() => DeleteResultResponse._();

  DeleteResultResponse._();

  factory DeleteResultResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteResultResponse()..mergeFromBuffer(data, registry);
  factory DeleteResultResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteResultResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeleteResultResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'bloodtest.v1'),
      createEmptyInstance: DeleteResultResponse.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteResultResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteResultResponse copyWith(void Function(DeleteResultResponse) updates) =>
      super.copyWith((message) => updates(message as DeleteResultResponse))
          as DeleteResultResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DeleteResultResponse() / DeleteResultResponse.new instead')
  static DeleteResultResponse create() => DeleteResultResponse._();
  static $pb.GeneratedMessage $_createMessage() => DeleteResultResponse._();
  @$core.override
  DeleteResultResponse createEmptyInstance() => DeleteResultResponse._();
  @$core.pragma('dart2js:noInline')
  static DeleteResultResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeleteResultResponse>(
          DeleteResultResponse.$_createMessage);
  static DeleteResultResponse? _defaultInstance;
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
