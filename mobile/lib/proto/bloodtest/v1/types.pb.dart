// This is a generated file - do not edit.
//
// Generated from bloodtest/v1/types.proto.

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
    as $0;

import 'types.pbenum.dart';

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'types.pbenum.dart';

/// Test is an entry of the test catalogue, such as LDL cholesterol. Results
/// refer to a test by its code, so the same measurement lines up across labs
/// that print it under different names.
class Test extends $pb.GeneratedMessage {
  factory Test({
    $core.String? code,
    $core.String? name,
    $core.String? panel,
    $core.Iterable<$core.String>? aliases,
  }) {
    final result = Test._();
    if (code != null) result.code = code;
    if (name != null) result.name = name;
    if (panel != null) result.panel = panel;
    if (aliases != null) result.aliases.addAll(aliases);
    return result;
  }

  Test._();

  factory Test.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Test()..mergeFromBuffer(data, registry);
  factory Test.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Test()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Test',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'bloodtest.v1'),
      createEmptyInstance: Test.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'code')
    ..aOS(2, _omitFieldNames ? '' : 'name')
    ..aOS(3, _omitFieldNames ? '' : 'panel')
    ..pPS(4, _omitFieldNames ? '' : 'aliases')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Test clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Test copyWith(void Function(Test) updates) =>
      super.copyWith((message) => updates(message as Test)) as Test;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Test() / Test.new instead')
  static Test create() => Test._();
  static $pb.GeneratedMessage $_createMessage() => Test._();
  @$core.override
  Test createEmptyInstance() => Test._();
  @$core.pragma('dart2js:noInline')
  static Test getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Test>(Test.$_createMessage);
  static Test? _defaultInstance;

  /// Code is the canonical identifier, lower snake case (e.g. ldl_cholesterol).
  @$pb.TagNumber(1)
  $core.String get code => $_getSZ(0);
  @$pb.TagNumber(1)
  set code($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCode() => $_has(0);
  @$pb.TagNumber(1)
  void clearCode() => $_clearField(1);

  /// Name is the display name (e.g. "LDL Cholesterol").
  @$pb.TagNumber(2)
  $core.String get name => $_getSZ(1);
  @$pb.TagNumber(2)
  set name($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasName() => $_has(1);
  @$pb.TagNumber(2)
  void clearName() => $_clearField(2);

  /// Panel groups related tests (e.g. "Lipid Profile").
  @$pb.TagNumber(3)
  $core.String get panel => $_getSZ(2);
  @$pb.TagNumber(3)
  set panel($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasPanel() => $_has(2);
  @$pb.TagNumber(3)
  void clearPanel() => $_clearField(3);

  /// Aliases are other names labs print for this test.
  @$pb.TagNumber(4)
  $pb.PbList<$core.String> get aliases => $_getList(3);
}

/// ReferenceRange is the range a lab printed next to a result. Ranges change
/// over time, so each result carries its own.
class ReferenceRange extends $pb.GeneratedMessage {
  factory ReferenceRange({
    $core.double? low,
    $core.double? high,
    $core.String? text,
  }) {
    final result = ReferenceRange._();
    if (low != null) result.low = low;
    if (high != null) result.high = high;
    if (text != null) result.text = text;
    return result;
  }

  ReferenceRange._();

  factory ReferenceRange.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReferenceRange()..mergeFromBuffer(data, registry);
  factory ReferenceRange.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReferenceRange()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ReferenceRange',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'bloodtest.v1'),
      createEmptyInstance: ReferenceRange.$_createMessage)
    ..aD(1, _omitFieldNames ? '' : 'low')
    ..aD(2, _omitFieldNames ? '' : 'high')
    ..aOS(3, _omitFieldNames ? '' : 'text')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReferenceRange clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReferenceRange copyWith(void Function(ReferenceRange) updates) =>
      super.copyWith((message) => updates(message as ReferenceRange))
          as ReferenceRange;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ReferenceRange() / ReferenceRange.new instead')
  static ReferenceRange create() => ReferenceRange._();
  static $pb.GeneratedMessage $_createMessage() => ReferenceRange._();
  @$core.override
  ReferenceRange createEmptyInstance() => ReferenceRange._();
  @$core.pragma('dart2js:noInline')
  static ReferenceRange getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ReferenceRange>(
          ReferenceRange.$_createMessage);
  static ReferenceRange? _defaultInstance;

  /// Low is the lower bound, inclusive, when the range has one.
  @$pb.TagNumber(1)
  $core.double get low => $_getN(0);
  @$pb.TagNumber(1)
  set low($core.double value) => $_setDouble(0, value);
  @$pb.TagNumber(1)
  $core.bool hasLow() => $_has(0);
  @$pb.TagNumber(1)
  void clearLow() => $_clearField(1);

  /// High is the upper bound, inclusive, when the range has one.
  @$pb.TagNumber(2)
  $core.double get high => $_getN(1);
  @$pb.TagNumber(2)
  set high($core.double value) => $_setDouble(1, value);
  @$pb.TagNumber(2)
  $core.bool hasHigh() => $_has(1);
  @$pb.TagNumber(2)
  void clearHigh() => $_clearField(2);

  /// Text is the range as printed (e.g. "<5.2" or "40 - 129").
  @$pb.TagNumber(3)
  $core.String get text => $_getSZ(2);
  @$pb.TagNumber(3)
  set text($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasText() => $_has(2);
  @$pb.TagNumber(3)
  void clearText() => $_clearField(3);
}

/// Result is one measured value in a report.
class Result extends $pb.GeneratedMessage {
  factory Result({
    $fixnum.Int64? id,
    $fixnum.Int64? reportId,
    $core.String? testCode,
    $core.double? valueNumber,
    $core.String? valueText,
    $core.String? unit,
    ReferenceRange? reference,
    $core.String? labFlag,
    $core.String? comment,
    ResultStatus? status,
  }) {
    final result = Result._();
    if (id != null) result.id = id;
    if (reportId != null) result.reportId = reportId;
    if (testCode != null) result.testCode = testCode;
    if (valueNumber != null) result.valueNumber = valueNumber;
    if (valueText != null) result.valueText = valueText;
    if (unit != null) result.unit = unit;
    if (reference != null) result.reference = reference;
    if (labFlag != null) result.labFlag = labFlag;
    if (comment != null) result.comment = comment;
    if (status != null) result.status = status;
    return result;
  }

  Result._();

  factory Result.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Result()..mergeFromBuffer(data, registry);
  factory Result.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Result()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Result',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'bloodtest.v1'),
      createEmptyInstance: Result.$_createMessage)
    ..a<$fixnum.Int64>(1, _omitFieldNames ? '' : 'id', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        2, _omitFieldNames ? '' : 'reportId', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(3, _omitFieldNames ? '' : 'testCode')
    ..aD(4, _omitFieldNames ? '' : 'valueNumber')
    ..aOS(5, _omitFieldNames ? '' : 'valueText')
    ..aOS(6, _omitFieldNames ? '' : 'unit')
    ..aOM<ReferenceRange>(7, _omitFieldNames ? '' : 'reference',
        subBuilder: ReferenceRange.$_createMessage)
    ..aOS(8, _omitFieldNames ? '' : 'labFlag')
    ..aOS(9, _omitFieldNames ? '' : 'comment')
    ..aE<ResultStatus>(10, _omitFieldNames ? '' : 'status',
        enumValues: ResultStatus.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Result clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Result copyWith(void Function(Result) updates) =>
      super.copyWith((message) => updates(message as Result)) as Result;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Result() / Result.new instead')
  static Result create() => Result._();
  static $pb.GeneratedMessage $_createMessage() => Result._();
  @$core.override
  Result createEmptyInstance() => Result._();
  @$core.pragma('dart2js:noInline')
  static Result getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Result>(Result.$_createMessage);
  static Result? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get reportId => $_getI64(1);
  @$pb.TagNumber(2)
  set reportId($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasReportId() => $_has(1);
  @$pb.TagNumber(2)
  void clearReportId() => $_clearField(2);

  /// TestCode refers to Test.code.
  @$pb.TagNumber(3)
  $core.String get testCode => $_getSZ(2);
  @$pb.TagNumber(3)
  set testCode($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTestCode() => $_has(2);
  @$pb.TagNumber(3)
  void clearTestCode() => $_clearField(3);

  /// ValueNumber is set for numeric results.
  @$pb.TagNumber(4)
  $core.double get valueNumber => $_getN(3);
  @$pb.TagNumber(4)
  set valueNumber($core.double value) => $_setDouble(3, value);
  @$pb.TagNumber(4)
  $core.bool hasValueNumber() => $_has(3);
  @$pb.TagNumber(4)
  void clearValueNumber() => $_clearField(4);

  /// ValueText holds a qualitative result (e.g. "A Positive"), or the value
  /// as printed when it is not a plain number (e.g. "<0.3").
  @$pb.TagNumber(5)
  $core.String get valueText => $_getSZ(4);
  @$pb.TagNumber(5)
  set valueText($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasValueText() => $_has(4);
  @$pb.TagNumber(5)
  void clearValueText() => $_clearField(5);

  /// Unit as reported (e.g. "mmol/L").
  @$pb.TagNumber(6)
  $core.String get unit => $_getSZ(5);
  @$pb.TagNumber(6)
  set unit($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasUnit() => $_has(5);
  @$pb.TagNumber(6)
  void clearUnit() => $_clearField(6);

  @$pb.TagNumber(7)
  ReferenceRange get reference => $_getN(6);
  @$pb.TagNumber(7)
  set reference(ReferenceRange value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasReference() => $_has(6);
  @$pb.TagNumber(7)
  void clearReference() => $_clearField(7);
  @$pb.TagNumber(7)
  ReferenceRange ensureReference() => $_ensure(6);

  /// LabFlag is the flag the lab printed, if any (e.g. "H").
  @$pb.TagNumber(8)
  $core.String get labFlag => $_getSZ(7);
  @$pb.TagNumber(8)
  set labFlag($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasLabFlag() => $_has(7);
  @$pb.TagNumber(8)
  void clearLabFlag() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get comment => $_getSZ(8);
  @$pb.TagNumber(9)
  set comment($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasComment() => $_has(8);
  @$pb.TagNumber(9)
  void clearComment() => $_clearField(9);

  /// Status is computed by the server from value_number and reference; it is
  /// ignored on input.
  @$pb.TagNumber(10)
  ResultStatus get status => $_getN(9);
  @$pb.TagNumber(10)
  set status(ResultStatus value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasStatus() => $_has(9);
  @$pb.TagNumber(10)
  void clearStatus() => $_clearField(10);
}

/// Report is one blood draw, identified by its lab and lab number.
class Report extends $pb.GeneratedMessage {
  factory Report({
    $fixnum.Int64? id,
    $core.String? lab,
    $core.String? labNumber,
    $core.String? specimen,
    $0.Timestamp? collectedAt,
    $0.Timestamp? reportedAt,
    $core.String? sourceFile,
    $core.String? notes,
    $core.Iterable<Result>? results,
  }) {
    final result = Report._();
    if (id != null) result.id = id;
    if (lab != null) result.lab = lab;
    if (labNumber != null) result.labNumber = labNumber;
    if (specimen != null) result.specimen = specimen;
    if (collectedAt != null) result.collectedAt = collectedAt;
    if (reportedAt != null) result.reportedAt = reportedAt;
    if (sourceFile != null) result.sourceFile = sourceFile;
    if (notes != null) result.notes = notes;
    if (results != null) result.results.addAll(results);
    return result;
  }

  Report._();

  factory Report.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Report()..mergeFromBuffer(data, registry);
  factory Report.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Report()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Report',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'bloodtest.v1'),
      createEmptyInstance: Report.$_createMessage)
    ..a<$fixnum.Int64>(1, _omitFieldNames ? '' : 'id', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(2, _omitFieldNames ? '' : 'lab')
    ..aOS(3, _omitFieldNames ? '' : 'labNumber')
    ..aOS(4, _omitFieldNames ? '' : 'specimen')
    ..aOM<$0.Timestamp>(5, _omitFieldNames ? '' : 'collectedAt',
        subBuilder: $0.Timestamp.$_createMessage)
    ..aOM<$0.Timestamp>(6, _omitFieldNames ? '' : 'reportedAt',
        subBuilder: $0.Timestamp.$_createMessage)
    ..aOS(7, _omitFieldNames ? '' : 'sourceFile')
    ..aOS(8, _omitFieldNames ? '' : 'notes')
    ..pPM<Result>(9, _omitFieldNames ? '' : 'results',
        subBuilder: Result.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Report clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Report copyWith(void Function(Report) updates) =>
      super.copyWith((message) => updates(message as Report)) as Report;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Report() / Report.new instead')
  static Report create() => Report._();
  static $pb.GeneratedMessage $_createMessage() => Report._();
  @$core.override
  Report createEmptyInstance() => Report._();
  @$core.pragma('dart2js:noInline')
  static Report getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Report>(Report.$_createMessage);
  static Report? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get lab => $_getSZ(1);
  @$pb.TagNumber(2)
  set lab($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasLab() => $_has(1);
  @$pb.TagNumber(2)
  void clearLab() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get labNumber => $_getSZ(2);
  @$pb.TagNumber(3)
  set labNumber($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasLabNumber() => $_has(2);
  @$pb.TagNumber(3)
  void clearLabNumber() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get specimen => $_getSZ(3);
  @$pb.TagNumber(4)
  set specimen($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasSpecimen() => $_has(3);
  @$pb.TagNumber(4)
  void clearSpecimen() => $_clearField(4);

  @$pb.TagNumber(5)
  $0.Timestamp get collectedAt => $_getN(4);
  @$pb.TagNumber(5)
  set collectedAt($0.Timestamp value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasCollectedAt() => $_has(4);
  @$pb.TagNumber(5)
  void clearCollectedAt() => $_clearField(5);
  @$pb.TagNumber(5)
  $0.Timestamp ensureCollectedAt() => $_ensure(4);

  @$pb.TagNumber(6)
  $0.Timestamp get reportedAt => $_getN(5);
  @$pb.TagNumber(6)
  set reportedAt($0.Timestamp value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasReportedAt() => $_has(5);
  @$pb.TagNumber(6)
  void clearReportedAt() => $_clearField(6);
  @$pb.TagNumber(6)
  $0.Timestamp ensureReportedAt() => $_ensure(5);

  /// SourceFile is the name of the document the values came from.
  @$pb.TagNumber(7)
  $core.String get sourceFile => $_getSZ(6);
  @$pb.TagNumber(7)
  set sourceFile($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasSourceFile() => $_has(6);
  @$pb.TagNumber(7)
  void clearSourceFile() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get notes => $_getSZ(7);
  @$pb.TagNumber(8)
  set notes($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasNotes() => $_has(7);
  @$pb.TagNumber(8)
  void clearNotes() => $_clearField(8);

  @$pb.TagNumber(9)
  $pb.PbList<Result> get results => $_getList(8);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
