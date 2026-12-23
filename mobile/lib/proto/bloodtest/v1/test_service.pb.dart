// This is a generated file - do not edit.
//
// Generated from bloodtest/v1/test_service.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;
import 'package:protobuf/well_known_types/google/protobuf/timestamp.pb.dart'
    as $2;

import 'types.pb.dart' as $1;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class ListTestsRequest extends $pb.GeneratedMessage {
  factory ListTestsRequest() => ListTestsRequest._();

  ListTestsRequest._();

  factory ListTestsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListTestsRequest()..mergeFromBuffer(data, registry);
  factory ListTestsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListTestsRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListTestsRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'bloodtest.v1'),
      createEmptyInstance: ListTestsRequest.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListTestsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListTestsRequest copyWith(void Function(ListTestsRequest) updates) =>
      super.copyWith((message) => updates(message as ListTestsRequest))
          as ListTestsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ListTestsRequest() / ListTestsRequest.new instead')
  static ListTestsRequest create() => ListTestsRequest._();
  static $pb.GeneratedMessage $_createMessage() => ListTestsRequest._();
  @$core.override
  ListTestsRequest createEmptyInstance() => ListTestsRequest._();
  @$core.pragma('dart2js:noInline')
  static ListTestsRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ListTestsRequest>(
          ListTestsRequest.$_createMessage);
  static ListTestsRequest? _defaultInstance;
}

class ListTestsResponse extends $pb.GeneratedMessage {
  factory ListTestsResponse({
    $core.Iterable<$1.Test>? tests,
  }) {
    final result = ListTestsResponse._();
    if (tests != null) result.tests.addAll(tests);
    return result;
  }

  ListTestsResponse._();

  factory ListTestsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListTestsResponse()..mergeFromBuffer(data, registry);
  factory ListTestsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListTestsResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListTestsResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'bloodtest.v1'),
      createEmptyInstance: ListTestsResponse.$_createMessage)
    ..pPM<$1.Test>(1, _omitFieldNames ? '' : 'tests',
        subBuilder: $1.Test.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListTestsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListTestsResponse copyWith(void Function(ListTestsResponse) updates) =>
      super.copyWith((message) => updates(message as ListTestsResponse))
          as ListTestsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ListTestsResponse() / ListTestsResponse.new instead')
  static ListTestsResponse create() => ListTestsResponse._();
  static $pb.GeneratedMessage $_createMessage() => ListTestsResponse._();
  @$core.override
  ListTestsResponse createEmptyInstance() => ListTestsResponse._();
  @$core.pragma('dart2js:noInline')
  static ListTestsResponse getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ListTestsResponse>(
          ListTestsResponse.$_createMessage);
  static ListTestsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$1.Test> get tests => $_getList(0);
}

class UpsertTestRequest extends $pb.GeneratedMessage {
  factory UpsertTestRequest({
    $1.Test? test,
  }) {
    final result = UpsertTestRequest._();
    if (test != null) result.test = test;
    return result;
  }

  UpsertTestRequest._();

  factory UpsertTestRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpsertTestRequest()..mergeFromBuffer(data, registry);
  factory UpsertTestRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpsertTestRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpsertTestRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'bloodtest.v1'),
      createEmptyInstance: UpsertTestRequest.$_createMessage)
    ..aOM<$1.Test>(1, _omitFieldNames ? '' : 'test',
        subBuilder: $1.Test.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpsertTestRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpsertTestRequest copyWith(void Function(UpsertTestRequest) updates) =>
      super.copyWith((message) => updates(message as UpsertTestRequest))
          as UpsertTestRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use UpsertTestRequest() / UpsertTestRequest.new instead')
  static UpsertTestRequest create() => UpsertTestRequest._();
  static $pb.GeneratedMessage $_createMessage() => UpsertTestRequest._();
  @$core.override
  UpsertTestRequest createEmptyInstance() => UpsertTestRequest._();
  @$core.pragma('dart2js:noInline')
  static UpsertTestRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<UpsertTestRequest>(
          UpsertTestRequest.$_createMessage);
  static UpsertTestRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $1.Test get test => $_getN(0);
  @$pb.TagNumber(1)
  set test($1.Test value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasTest() => $_has(0);
  @$pb.TagNumber(1)
  void clearTest() => $_clearField(1);
  @$pb.TagNumber(1)
  $1.Test ensureTest() => $_ensure(0);
}

class UpsertTestResponse extends $pb.GeneratedMessage {
  factory UpsertTestResponse({
    $1.Test? test,
  }) {
    final result = UpsertTestResponse._();
    if (test != null) result.test = test;
    return result;
  }

  UpsertTestResponse._();

  factory UpsertTestResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpsertTestResponse()..mergeFromBuffer(data, registry);
  factory UpsertTestResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpsertTestResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpsertTestResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'bloodtest.v1'),
      createEmptyInstance: UpsertTestResponse.$_createMessage)
    ..aOM<$1.Test>(1, _omitFieldNames ? '' : 'test',
        subBuilder: $1.Test.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpsertTestResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpsertTestResponse copyWith(void Function(UpsertTestResponse) updates) =>
      super.copyWith((message) => updates(message as UpsertTestResponse))
          as UpsertTestResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use UpsertTestResponse() / UpsertTestResponse.new instead')
  static UpsertTestResponse create() => UpsertTestResponse._();
  static $pb.GeneratedMessage $_createMessage() => UpsertTestResponse._();
  @$core.override
  UpsertTestResponse createEmptyInstance() => UpsertTestResponse._();
  @$core.pragma('dart2js:noInline')
  static UpsertTestResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpsertTestResponse>(
          UpsertTestResponse.$_createMessage);
  static UpsertTestResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $1.Test get test => $_getN(0);
  @$pb.TagNumber(1)
  set test($1.Test value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasTest() => $_has(0);
  @$pb.TagNumber(1)
  void clearTest() => $_clearField(1);
  @$pb.TagNumber(1)
  $1.Test ensureTest() => $_ensure(0);
}

class ListResultsByTestRequest extends $pb.GeneratedMessage {
  factory ListResultsByTestRequest({
    $core.String? code,
    $2.Timestamp? from,
    $2.Timestamp? to,
  }) {
    final result = ListResultsByTestRequest._();
    if (code != null) result.code = code;
    if (from != null) result.from = from;
    if (to != null) result.to = to;
    return result;
  }

  ListResultsByTestRequest._();

  factory ListResultsByTestRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListResultsByTestRequest()..mergeFromBuffer(data, registry);
  factory ListResultsByTestRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListResultsByTestRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListResultsByTestRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'bloodtest.v1'),
      createEmptyInstance: ListResultsByTestRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'code')
    ..aOM<$2.Timestamp>(2, _omitFieldNames ? '' : 'from',
        subBuilder: $2.Timestamp.$_createMessage)
    ..aOM<$2.Timestamp>(3, _omitFieldNames ? '' : 'to',
        subBuilder: $2.Timestamp.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListResultsByTestRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListResultsByTestRequest copyWith(
          void Function(ListResultsByTestRequest) updates) =>
      super.copyWith((message) => updates(message as ListResultsByTestRequest))
          as ListResultsByTestRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListResultsByTestRequest() / ListResultsByTestRequest.new instead')
  static ListResultsByTestRequest create() => ListResultsByTestRequest._();
  static $pb.GeneratedMessage $_createMessage() => ListResultsByTestRequest._();
  @$core.override
  ListResultsByTestRequest createEmptyInstance() =>
      ListResultsByTestRequest._();
  @$core.pragma('dart2js:noInline')
  static ListResultsByTestRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListResultsByTestRequest>(
          ListResultsByTestRequest.$_createMessage);
  static ListResultsByTestRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get code => $_getSZ(0);
  @$pb.TagNumber(1)
  set code($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCode() => $_has(0);
  @$pb.TagNumber(1)
  void clearCode() => $_clearField(1);

  @$pb.TagNumber(2)
  $2.Timestamp get from => $_getN(1);
  @$pb.TagNumber(2)
  set from($2.Timestamp value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasFrom() => $_has(1);
  @$pb.TagNumber(2)
  void clearFrom() => $_clearField(2);
  @$pb.TagNumber(2)
  $2.Timestamp ensureFrom() => $_ensure(1);

  @$pb.TagNumber(3)
  $2.Timestamp get to => $_getN(2);
  @$pb.TagNumber(3)
  set to($2.Timestamp value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasTo() => $_has(2);
  @$pb.TagNumber(3)
  void clearTo() => $_clearField(3);
  @$pb.TagNumber(3)
  $2.Timestamp ensureTo() => $_ensure(2);
}

/// TrendPoint is a result with the report fields a trend needs.
class TrendPoint extends $pb.GeneratedMessage {
  factory TrendPoint({
    $2.Timestamp? collectedAt,
    $core.String? lab,
    $1.Result? result,
  }) {
    final result$ = TrendPoint._();
    if (collectedAt != null) result$.collectedAt = collectedAt;
    if (lab != null) result$.lab = lab;
    if (result != null) result$.result = result;
    return result$;
  }

  TrendPoint._();

  factory TrendPoint.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TrendPoint()..mergeFromBuffer(data, registry);
  factory TrendPoint.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TrendPoint()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TrendPoint',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'bloodtest.v1'),
      createEmptyInstance: TrendPoint.$_createMessage)
    ..aOM<$2.Timestamp>(1, _omitFieldNames ? '' : 'collectedAt',
        subBuilder: $2.Timestamp.$_createMessage)
    ..aOS(2, _omitFieldNames ? '' : 'lab')
    ..aOM<$1.Result>(3, _omitFieldNames ? '' : 'result',
        subBuilder: $1.Result.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TrendPoint clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TrendPoint copyWith(void Function(TrendPoint) updates) =>
      super.copyWith((message) => updates(message as TrendPoint)) as TrendPoint;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use TrendPoint() / TrendPoint.new instead')
  static TrendPoint create() => TrendPoint._();
  static $pb.GeneratedMessage $_createMessage() => TrendPoint._();
  @$core.override
  TrendPoint createEmptyInstance() => TrendPoint._();
  @$core.pragma('dart2js:noInline')
  static TrendPoint getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TrendPoint>(TrendPoint.$_createMessage);
  static TrendPoint? _defaultInstance;

  @$pb.TagNumber(1)
  $2.Timestamp get collectedAt => $_getN(0);
  @$pb.TagNumber(1)
  set collectedAt($2.Timestamp value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasCollectedAt() => $_has(0);
  @$pb.TagNumber(1)
  void clearCollectedAt() => $_clearField(1);
  @$pb.TagNumber(1)
  $2.Timestamp ensureCollectedAt() => $_ensure(0);

  @$pb.TagNumber(2)
  $core.String get lab => $_getSZ(1);
  @$pb.TagNumber(2)
  set lab($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasLab() => $_has(1);
  @$pb.TagNumber(2)
  void clearLab() => $_clearField(2);

  @$pb.TagNumber(3)
  $1.Result get result => $_getN(2);
  @$pb.TagNumber(3)
  set result($1.Result value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasResult() => $_has(2);
  @$pb.TagNumber(3)
  void clearResult() => $_clearField(3);
  @$pb.TagNumber(3)
  $1.Result ensureResult() => $_ensure(2);
}

class ListResultsByTestResponse extends $pb.GeneratedMessage {
  factory ListResultsByTestResponse({
    $1.Test? test,
    $core.Iterable<TrendPoint>? points,
  }) {
    final result = ListResultsByTestResponse._();
    if (test != null) result.test = test;
    if (points != null) result.points.addAll(points);
    return result;
  }

  ListResultsByTestResponse._();

  factory ListResultsByTestResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListResultsByTestResponse()..mergeFromBuffer(data, registry);
  factory ListResultsByTestResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListResultsByTestResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListResultsByTestResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'bloodtest.v1'),
      createEmptyInstance: ListResultsByTestResponse.$_createMessage)
    ..aOM<$1.Test>(1, _omitFieldNames ? '' : 'test',
        subBuilder: $1.Test.$_createMessage)
    ..pPM<TrendPoint>(2, _omitFieldNames ? '' : 'points',
        subBuilder: TrendPoint.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListResultsByTestResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListResultsByTestResponse copyWith(
          void Function(ListResultsByTestResponse) updates) =>
      super.copyWith((message) => updates(message as ListResultsByTestResponse))
          as ListResultsByTestResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListResultsByTestResponse() / ListResultsByTestResponse.new instead')
  static ListResultsByTestResponse create() => ListResultsByTestResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      ListResultsByTestResponse._();
  @$core.override
  ListResultsByTestResponse createEmptyInstance() =>
      ListResultsByTestResponse._();
  @$core.pragma('dart2js:noInline')
  static ListResultsByTestResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListResultsByTestResponse>(
          ListResultsByTestResponse.$_createMessage);
  static ListResultsByTestResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $1.Test get test => $_getN(0);
  @$pb.TagNumber(1)
  set test($1.Test value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasTest() => $_has(0);
  @$pb.TagNumber(1)
  void clearTest() => $_clearField(1);
  @$pb.TagNumber(1)
  $1.Test ensureTest() => $_ensure(0);

  @$pb.TagNumber(2)
  $pb.PbList<TrendPoint> get points => $_getList(1);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
