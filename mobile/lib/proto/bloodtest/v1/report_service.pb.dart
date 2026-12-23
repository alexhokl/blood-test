// This is a generated file - do not edit.
//
// Generated from bloodtest/v1/report_service.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;
import 'package:protobuf/well_known_types/google/protobuf/timestamp.pb.dart'
    as $2;

import 'types.pb.dart' as $1;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class CreateReportRequest extends $pb.GeneratedMessage {
  factory CreateReportRequest({
    $1.Report? report,
  }) {
    final result = CreateReportRequest._();
    if (report != null) result.report = report;
    return result;
  }

  CreateReportRequest._();

  factory CreateReportRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateReportRequest()..mergeFromBuffer(data, registry);
  factory CreateReportRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateReportRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateReportRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'bloodtest.v1'),
      createEmptyInstance: CreateReportRequest.$_createMessage)
    ..aOM<$1.Report>(1, _omitFieldNames ? '' : 'report',
        subBuilder: $1.Report.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateReportRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateReportRequest copyWith(void Function(CreateReportRequest) updates) =>
      super.copyWith((message) => updates(message as CreateReportRequest))
          as CreateReportRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use CreateReportRequest() / CreateReportRequest.new instead')
  static CreateReportRequest create() => CreateReportRequest._();
  static $pb.GeneratedMessage $_createMessage() => CreateReportRequest._();
  @$core.override
  CreateReportRequest createEmptyInstance() => CreateReportRequest._();
  @$core.pragma('dart2js:noInline')
  static CreateReportRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CreateReportRequest>(
          CreateReportRequest.$_createMessage);
  static CreateReportRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $1.Report get report => $_getN(0);
  @$pb.TagNumber(1)
  set report($1.Report value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasReport() => $_has(0);
  @$pb.TagNumber(1)
  void clearReport() => $_clearField(1);
  @$pb.TagNumber(1)
  $1.Report ensureReport() => $_ensure(0);
}

class CreateReportResponse extends $pb.GeneratedMessage {
  factory CreateReportResponse({
    $1.Report? report,
  }) {
    final result = CreateReportResponse._();
    if (report != null) result.report = report;
    return result;
  }

  CreateReportResponse._();

  factory CreateReportResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateReportResponse()..mergeFromBuffer(data, registry);
  factory CreateReportResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateReportResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateReportResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'bloodtest.v1'),
      createEmptyInstance: CreateReportResponse.$_createMessage)
    ..aOM<$1.Report>(1, _omitFieldNames ? '' : 'report',
        subBuilder: $1.Report.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateReportResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateReportResponse copyWith(void Function(CreateReportResponse) updates) =>
      super.copyWith((message) => updates(message as CreateReportResponse))
          as CreateReportResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use CreateReportResponse() / CreateReportResponse.new instead')
  static CreateReportResponse create() => CreateReportResponse._();
  static $pb.GeneratedMessage $_createMessage() => CreateReportResponse._();
  @$core.override
  CreateReportResponse createEmptyInstance() => CreateReportResponse._();
  @$core.pragma('dart2js:noInline')
  static CreateReportResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CreateReportResponse>(
          CreateReportResponse.$_createMessage);
  static CreateReportResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $1.Report get report => $_getN(0);
  @$pb.TagNumber(1)
  set report($1.Report value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasReport() => $_has(0);
  @$pb.TagNumber(1)
  void clearReport() => $_clearField(1);
  @$pb.TagNumber(1)
  $1.Report ensureReport() => $_ensure(0);
}

class GetReportRequest extends $pb.GeneratedMessage {
  factory GetReportRequest({
    $fixnum.Int64? id,
  }) {
    final result = GetReportRequest._();
    if (id != null) result.id = id;
    return result;
  }

  GetReportRequest._();

  factory GetReportRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetReportRequest()..mergeFromBuffer(data, registry);
  factory GetReportRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetReportRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetReportRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'bloodtest.v1'),
      createEmptyInstance: GetReportRequest.$_createMessage)
    ..a<$fixnum.Int64>(1, _omitFieldNames ? '' : 'id', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetReportRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetReportRequest copyWith(void Function(GetReportRequest) updates) =>
      super.copyWith((message) => updates(message as GetReportRequest))
          as GetReportRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use GetReportRequest() / GetReportRequest.new instead')
  static GetReportRequest create() => GetReportRequest._();
  static $pb.GeneratedMessage $_createMessage() => GetReportRequest._();
  @$core.override
  GetReportRequest createEmptyInstance() => GetReportRequest._();
  @$core.pragma('dart2js:noInline')
  static GetReportRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<GetReportRequest>(
          GetReportRequest.$_createMessage);
  static GetReportRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);
}

class GetReportResponse extends $pb.GeneratedMessage {
  factory GetReportResponse({
    $1.Report? report,
  }) {
    final result = GetReportResponse._();
    if (report != null) result.report = report;
    return result;
  }

  GetReportResponse._();

  factory GetReportResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetReportResponse()..mergeFromBuffer(data, registry);
  factory GetReportResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetReportResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetReportResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'bloodtest.v1'),
      createEmptyInstance: GetReportResponse.$_createMessage)
    ..aOM<$1.Report>(1, _omitFieldNames ? '' : 'report',
        subBuilder: $1.Report.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetReportResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetReportResponse copyWith(void Function(GetReportResponse) updates) =>
      super.copyWith((message) => updates(message as GetReportResponse))
          as GetReportResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use GetReportResponse() / GetReportResponse.new instead')
  static GetReportResponse create() => GetReportResponse._();
  static $pb.GeneratedMessage $_createMessage() => GetReportResponse._();
  @$core.override
  GetReportResponse createEmptyInstance() => GetReportResponse._();
  @$core.pragma('dart2js:noInline')
  static GetReportResponse getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<GetReportResponse>(
          GetReportResponse.$_createMessage);
  static GetReportResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $1.Report get report => $_getN(0);
  @$pb.TagNumber(1)
  set report($1.Report value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasReport() => $_has(0);
  @$pb.TagNumber(1)
  void clearReport() => $_clearField(1);
  @$pb.TagNumber(1)
  $1.Report ensureReport() => $_ensure(0);
}

class ListReportsRequest extends $pb.GeneratedMessage {
  factory ListReportsRequest({
    $2.Timestamp? from,
    $2.Timestamp? to,
  }) {
    final result = ListReportsRequest._();
    if (from != null) result.from = from;
    if (to != null) result.to = to;
    return result;
  }

  ListReportsRequest._();

  factory ListReportsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListReportsRequest()..mergeFromBuffer(data, registry);
  factory ListReportsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListReportsRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListReportsRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'bloodtest.v1'),
      createEmptyInstance: ListReportsRequest.$_createMessage)
    ..aOM<$2.Timestamp>(1, _omitFieldNames ? '' : 'from',
        subBuilder: $2.Timestamp.$_createMessage)
    ..aOM<$2.Timestamp>(2, _omitFieldNames ? '' : 'to',
        subBuilder: $2.Timestamp.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListReportsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListReportsRequest copyWith(void Function(ListReportsRequest) updates) =>
      super.copyWith((message) => updates(message as ListReportsRequest))
          as ListReportsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ListReportsRequest() / ListReportsRequest.new instead')
  static ListReportsRequest create() => ListReportsRequest._();
  static $pb.GeneratedMessage $_createMessage() => ListReportsRequest._();
  @$core.override
  ListReportsRequest createEmptyInstance() => ListReportsRequest._();
  @$core.pragma('dart2js:noInline')
  static ListReportsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListReportsRequest>(
          ListReportsRequest.$_createMessage);
  static ListReportsRequest? _defaultInstance;

  /// From limits the list to reports collected at or after this time.
  @$pb.TagNumber(1)
  $2.Timestamp get from => $_getN(0);
  @$pb.TagNumber(1)
  set from($2.Timestamp value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasFrom() => $_has(0);
  @$pb.TagNumber(1)
  void clearFrom() => $_clearField(1);
  @$pb.TagNumber(1)
  $2.Timestamp ensureFrom() => $_ensure(0);

  /// To limits the list to reports collected at or before this time.
  @$pb.TagNumber(2)
  $2.Timestamp get to => $_getN(1);
  @$pb.TagNumber(2)
  set to($2.Timestamp value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasTo() => $_has(1);
  @$pb.TagNumber(2)
  void clearTo() => $_clearField(2);
  @$pb.TagNumber(2)
  $2.Timestamp ensureTo() => $_ensure(1);
}

class ListReportsResponse extends $pb.GeneratedMessage {
  factory ListReportsResponse({
    $core.Iterable<$1.Report>? reports,
  }) {
    final result = ListReportsResponse._();
    if (reports != null) result.reports.addAll(reports);
    return result;
  }

  ListReportsResponse._();

  factory ListReportsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListReportsResponse()..mergeFromBuffer(data, registry);
  factory ListReportsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListReportsResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListReportsResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'bloodtest.v1'),
      createEmptyInstance: ListReportsResponse.$_createMessage)
    ..pPM<$1.Report>(1, _omitFieldNames ? '' : 'reports',
        subBuilder: $1.Report.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListReportsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListReportsResponse copyWith(void Function(ListReportsResponse) updates) =>
      super.copyWith((message) => updates(message as ListReportsResponse))
          as ListReportsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use ListReportsResponse() / ListReportsResponse.new instead')
  static ListReportsResponse create() => ListReportsResponse._();
  static $pb.GeneratedMessage $_createMessage() => ListReportsResponse._();
  @$core.override
  ListReportsResponse createEmptyInstance() => ListReportsResponse._();
  @$core.pragma('dart2js:noInline')
  static ListReportsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListReportsResponse>(
          ListReportsResponse.$_createMessage);
  static ListReportsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$1.Report> get reports => $_getList(0);
}

class UpdateReportRequest extends $pb.GeneratedMessage {
  factory UpdateReportRequest({
    $1.Report? report,
  }) {
    final result = UpdateReportRequest._();
    if (report != null) result.report = report;
    return result;
  }

  UpdateReportRequest._();

  factory UpdateReportRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateReportRequest()..mergeFromBuffer(data, registry);
  factory UpdateReportRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateReportRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateReportRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'bloodtest.v1'),
      createEmptyInstance: UpdateReportRequest.$_createMessage)
    ..aOM<$1.Report>(1, _omitFieldNames ? '' : 'report',
        subBuilder: $1.Report.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateReportRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateReportRequest copyWith(void Function(UpdateReportRequest) updates) =>
      super.copyWith((message) => updates(message as UpdateReportRequest))
          as UpdateReportRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use UpdateReportRequest() / UpdateReportRequest.new instead')
  static UpdateReportRequest create() => UpdateReportRequest._();
  static $pb.GeneratedMessage $_createMessage() => UpdateReportRequest._();
  @$core.override
  UpdateReportRequest createEmptyInstance() => UpdateReportRequest._();
  @$core.pragma('dart2js:noInline')
  static UpdateReportRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateReportRequest>(
          UpdateReportRequest.$_createMessage);
  static UpdateReportRequest? _defaultInstance;

  /// Report carries the id of the report to update and its new header fields.
  @$pb.TagNumber(1)
  $1.Report get report => $_getN(0);
  @$pb.TagNumber(1)
  set report($1.Report value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasReport() => $_has(0);
  @$pb.TagNumber(1)
  void clearReport() => $_clearField(1);
  @$pb.TagNumber(1)
  $1.Report ensureReport() => $_ensure(0);
}

class UpdateReportResponse extends $pb.GeneratedMessage {
  factory UpdateReportResponse({
    $1.Report? report,
  }) {
    final result = UpdateReportResponse._();
    if (report != null) result.report = report;
    return result;
  }

  UpdateReportResponse._();

  factory UpdateReportResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateReportResponse()..mergeFromBuffer(data, registry);
  factory UpdateReportResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateReportResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateReportResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'bloodtest.v1'),
      createEmptyInstance: UpdateReportResponse.$_createMessage)
    ..aOM<$1.Report>(1, _omitFieldNames ? '' : 'report',
        subBuilder: $1.Report.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateReportResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateReportResponse copyWith(void Function(UpdateReportResponse) updates) =>
      super.copyWith((message) => updates(message as UpdateReportResponse))
          as UpdateReportResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UpdateReportResponse() / UpdateReportResponse.new instead')
  static UpdateReportResponse create() => UpdateReportResponse._();
  static $pb.GeneratedMessage $_createMessage() => UpdateReportResponse._();
  @$core.override
  UpdateReportResponse createEmptyInstance() => UpdateReportResponse._();
  @$core.pragma('dart2js:noInline')
  static UpdateReportResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateReportResponse>(
          UpdateReportResponse.$_createMessage);
  static UpdateReportResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $1.Report get report => $_getN(0);
  @$pb.TagNumber(1)
  set report($1.Report value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasReport() => $_has(0);
  @$pb.TagNumber(1)
  void clearReport() => $_clearField(1);
  @$pb.TagNumber(1)
  $1.Report ensureReport() => $_ensure(0);
}

class DeleteReportRequest extends $pb.GeneratedMessage {
  factory DeleteReportRequest({
    $fixnum.Int64? id,
  }) {
    final result = DeleteReportRequest._();
    if (id != null) result.id = id;
    return result;
  }

  DeleteReportRequest._();

  factory DeleteReportRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteReportRequest()..mergeFromBuffer(data, registry);
  factory DeleteReportRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteReportRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeleteReportRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'bloodtest.v1'),
      createEmptyInstance: DeleteReportRequest.$_createMessage)
    ..a<$fixnum.Int64>(1, _omitFieldNames ? '' : 'id', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteReportRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteReportRequest copyWith(void Function(DeleteReportRequest) updates) =>
      super.copyWith((message) => updates(message as DeleteReportRequest))
          as DeleteReportRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use DeleteReportRequest() / DeleteReportRequest.new instead')
  static DeleteReportRequest create() => DeleteReportRequest._();
  static $pb.GeneratedMessage $_createMessage() => DeleteReportRequest._();
  @$core.override
  DeleteReportRequest createEmptyInstance() => DeleteReportRequest._();
  @$core.pragma('dart2js:noInline')
  static DeleteReportRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeleteReportRequest>(
          DeleteReportRequest.$_createMessage);
  static DeleteReportRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);
}

class DeleteReportResponse extends $pb.GeneratedMessage {
  factory DeleteReportResponse() => DeleteReportResponse._();

  DeleteReportResponse._();

  factory DeleteReportResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteReportResponse()..mergeFromBuffer(data, registry);
  factory DeleteReportResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteReportResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeleteReportResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'bloodtest.v1'),
      createEmptyInstance: DeleteReportResponse.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteReportResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteReportResponse copyWith(void Function(DeleteReportResponse) updates) =>
      super.copyWith((message) => updates(message as DeleteReportResponse))
          as DeleteReportResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DeleteReportResponse() / DeleteReportResponse.new instead')
  static DeleteReportResponse create() => DeleteReportResponse._();
  static $pb.GeneratedMessage $_createMessage() => DeleteReportResponse._();
  @$core.override
  DeleteReportResponse createEmptyInstance() => DeleteReportResponse._();
  @$core.pragma('dart2js:noInline')
  static DeleteReportResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeleteReportResponse>(
          DeleteReportResponse.$_createMessage);
  static DeleteReportResponse? _defaultInstance;
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
