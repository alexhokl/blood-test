// This is a generated file - do not edit.
//
// Generated from bloodtest/v1/import_service.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

import 'types.pb.dart' as $1;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class ImportReportsRequest extends $pb.GeneratedMessage {
  factory ImportReportsRequest({
    $core.Iterable<$1.Test>? tests,
    $core.Iterable<$1.Report>? reports,
  }) {
    final result = ImportReportsRequest._();
    if (tests != null) result.tests.addAll(tests);
    if (reports != null) result.reports.addAll(reports);
    return result;
  }

  ImportReportsRequest._();

  factory ImportReportsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ImportReportsRequest()..mergeFromBuffer(data, registry);
  factory ImportReportsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ImportReportsRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ImportReportsRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'bloodtest.v1'),
      createEmptyInstance: ImportReportsRequest.$_createMessage)
    ..pPM<$1.Test>(1, _omitFieldNames ? '' : 'tests',
        subBuilder: $1.Test.$_createMessage)
    ..pPM<$1.Report>(2, _omitFieldNames ? '' : 'reports',
        subBuilder: $1.Report.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ImportReportsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ImportReportsRequest copyWith(void Function(ImportReportsRequest) updates) =>
      super.copyWith((message) => updates(message as ImportReportsRequest))
          as ImportReportsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ImportReportsRequest() / ImportReportsRequest.new instead')
  static ImportReportsRequest create() => ImportReportsRequest._();
  static $pb.GeneratedMessage $_createMessage() => ImportReportsRequest._();
  @$core.override
  ImportReportsRequest createEmptyInstance() => ImportReportsRequest._();
  @$core.pragma('dart2js:noInline')
  static ImportReportsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ImportReportsRequest>(
          ImportReportsRequest.$_createMessage);
  static ImportReportsRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$1.Test> get tests => $_getList(0);

  @$pb.TagNumber(2)
  $pb.PbList<$1.Report> get reports => $_getList(1);
}

class ImportReportsResponse extends $pb.GeneratedMessage {
  factory ImportReportsResponse({
    $core.int? testsUpserted,
    $core.int? reportsCreated,
    $core.int? reportsMerged,
    $core.int? resultsAdded,
    $core.int? resultsSkipped,
  }) {
    final result = ImportReportsResponse._();
    if (testsUpserted != null) result.testsUpserted = testsUpserted;
    if (reportsCreated != null) result.reportsCreated = reportsCreated;
    if (reportsMerged != null) result.reportsMerged = reportsMerged;
    if (resultsAdded != null) result.resultsAdded = resultsAdded;
    if (resultsSkipped != null) result.resultsSkipped = resultsSkipped;
    return result;
  }

  ImportReportsResponse._();

  factory ImportReportsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ImportReportsResponse()..mergeFromBuffer(data, registry);
  factory ImportReportsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ImportReportsResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ImportReportsResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'bloodtest.v1'),
      createEmptyInstance: ImportReportsResponse.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'testsUpserted',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(2, _omitFieldNames ? '' : 'reportsCreated',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(3, _omitFieldNames ? '' : 'reportsMerged',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(4, _omitFieldNames ? '' : 'resultsAdded',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(5, _omitFieldNames ? '' : 'resultsSkipped',
        fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ImportReportsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ImportReportsResponse copyWith(
          void Function(ImportReportsResponse) updates) =>
      super.copyWith((message) => updates(message as ImportReportsResponse))
          as ImportReportsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ImportReportsResponse() / ImportReportsResponse.new instead')
  static ImportReportsResponse create() => ImportReportsResponse._();
  static $pb.GeneratedMessage $_createMessage() => ImportReportsResponse._();
  @$core.override
  ImportReportsResponse createEmptyInstance() => ImportReportsResponse._();
  @$core.pragma('dart2js:noInline')
  static ImportReportsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ImportReportsResponse>(
          ImportReportsResponse.$_createMessage);
  static ImportReportsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get testsUpserted => $_getIZ(0);
  @$pb.TagNumber(1)
  set testsUpserted($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTestsUpserted() => $_has(0);
  @$pb.TagNumber(1)
  void clearTestsUpserted() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get reportsCreated => $_getIZ(1);
  @$pb.TagNumber(2)
  set reportsCreated($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasReportsCreated() => $_has(1);
  @$pb.TagNumber(2)
  void clearReportsCreated() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get reportsMerged => $_getIZ(2);
  @$pb.TagNumber(3)
  set reportsMerged($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasReportsMerged() => $_has(2);
  @$pb.TagNumber(3)
  void clearReportsMerged() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get resultsAdded => $_getIZ(3);
  @$pb.TagNumber(4)
  set resultsAdded($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasResultsAdded() => $_has(3);
  @$pb.TagNumber(4)
  void clearResultsAdded() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.int get resultsSkipped => $_getIZ(4);
  @$pb.TagNumber(5)
  set resultsSkipped($core.int value) => $_setUnsignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasResultsSkipped() => $_has(4);
  @$pb.TagNumber(5)
  void clearResultsSkipped() => $_clearField(5);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
