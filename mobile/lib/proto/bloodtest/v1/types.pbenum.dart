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

import 'package:protobuf/protobuf.dart' as $pb;

/// ResultStatus compares a numeric value with its reference range.
class ResultStatus extends $pb.ProtobufEnum {
  /// The status cannot be determined: no numeric value or no bound.
  static const ResultStatus RESULT_STATUS_UNSPECIFIED =
      ResultStatus._(0, _omitEnumNames ? '' : 'RESULT_STATUS_UNSPECIFIED');
  static const ResultStatus RESULT_STATUS_NORMAL =
      ResultStatus._(1, _omitEnumNames ? '' : 'RESULT_STATUS_NORMAL');
  static const ResultStatus RESULT_STATUS_LOW =
      ResultStatus._(2, _omitEnumNames ? '' : 'RESULT_STATUS_LOW');
  static const ResultStatus RESULT_STATUS_HIGH =
      ResultStatus._(3, _omitEnumNames ? '' : 'RESULT_STATUS_HIGH');

  static const $core.List<ResultStatus> values = <ResultStatus>[
    RESULT_STATUS_UNSPECIFIED,
    RESULT_STATUS_NORMAL,
    RESULT_STATUS_LOW,
    RESULT_STATUS_HIGH,
  ];

  static final $core.List<ResultStatus?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static ResultStatus? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ResultStatus._(super.value, super.name);
}

const $core.bool _omitEnumNames =
    $core.bool.fromEnvironment('protobuf.omit_enum_names');
