// This is a generated file - do not edit.
//
// Generated from bloodtest/v1/result_service.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports
// ignore_for_file: unused_import

import 'dart:convert' as $convert;
import 'dart:core' as $core;
import 'dart:typed_data' as $typed_data;

@$core.Deprecated('Use addResultRequestDescriptor instead')
const AddResultRequest$json = {
  '1': 'AddResultRequest',
  '2': [
    {'1': 'report_id', '3': 1, '4': 1, '5': 4, '10': 'reportId'},
    {
      '1': 'result',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.bloodtest.v1.Result',
      '10': 'result'
    },
  ],
};

/// Descriptor for `AddResultRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List addResultRequestDescriptor = $convert.base64Decode(
    'ChBBZGRSZXN1bHRSZXF1ZXN0EhsKCXJlcG9ydF9pZBgBIAEoBFIIcmVwb3J0SWQSLAoGcmVzdW'
    'x0GAIgASgLMhQuYmxvb2R0ZXN0LnYxLlJlc3VsdFIGcmVzdWx0');

@$core.Deprecated('Use addResultResponseDescriptor instead')
const AddResultResponse$json = {
  '1': 'AddResultResponse',
  '2': [
    {
      '1': 'result',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.bloodtest.v1.Result',
      '10': 'result'
    },
  ],
};

/// Descriptor for `AddResultResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List addResultResponseDescriptor = $convert.base64Decode(
    'ChFBZGRSZXN1bHRSZXNwb25zZRIsCgZyZXN1bHQYASABKAsyFC5ibG9vZHRlc3QudjEuUmVzdW'
    'x0UgZyZXN1bHQ=');

@$core.Deprecated('Use getResultRequestDescriptor instead')
const GetResultRequest$json = {
  '1': 'GetResultRequest',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 4, '10': 'id'},
  ],
};

/// Descriptor for `GetResultRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getResultRequestDescriptor =
    $convert.base64Decode('ChBHZXRSZXN1bHRSZXF1ZXN0Eg4KAmlkGAEgASgEUgJpZA==');

@$core.Deprecated('Use getResultResponseDescriptor instead')
const GetResultResponse$json = {
  '1': 'GetResultResponse',
  '2': [
    {
      '1': 'result',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.bloodtest.v1.Result',
      '10': 'result'
    },
  ],
};

/// Descriptor for `GetResultResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getResultResponseDescriptor = $convert.base64Decode(
    'ChFHZXRSZXN1bHRSZXNwb25zZRIsCgZyZXN1bHQYASABKAsyFC5ibG9vZHRlc3QudjEuUmVzdW'
    'x0UgZyZXN1bHQ=');

@$core.Deprecated('Use updateResultRequestDescriptor instead')
const UpdateResultRequest$json = {
  '1': 'UpdateResultRequest',
  '2': [
    {
      '1': 'result',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.bloodtest.v1.Result',
      '10': 'result'
    },
  ],
};

/// Descriptor for `UpdateResultRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateResultRequestDescriptor = $convert.base64Decode(
    'ChNVcGRhdGVSZXN1bHRSZXF1ZXN0EiwKBnJlc3VsdBgBIAEoCzIULmJsb29kdGVzdC52MS5SZX'
    'N1bHRSBnJlc3VsdA==');

@$core.Deprecated('Use updateResultResponseDescriptor instead')
const UpdateResultResponse$json = {
  '1': 'UpdateResultResponse',
  '2': [
    {
      '1': 'result',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.bloodtest.v1.Result',
      '10': 'result'
    },
  ],
};

/// Descriptor for `UpdateResultResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateResultResponseDescriptor = $convert.base64Decode(
    'ChRVcGRhdGVSZXN1bHRSZXNwb25zZRIsCgZyZXN1bHQYASABKAsyFC5ibG9vZHRlc3QudjEuUm'
    'VzdWx0UgZyZXN1bHQ=');

@$core.Deprecated('Use deleteResultRequestDescriptor instead')
const DeleteResultRequest$json = {
  '1': 'DeleteResultRequest',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 4, '10': 'id'},
  ],
};

/// Descriptor for `DeleteResultRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deleteResultRequestDescriptor = $convert
    .base64Decode('ChNEZWxldGVSZXN1bHRSZXF1ZXN0Eg4KAmlkGAEgASgEUgJpZA==');

@$core.Deprecated('Use deleteResultResponseDescriptor instead')
const DeleteResultResponse$json = {
  '1': 'DeleteResultResponse',
};

/// Descriptor for `DeleteResultResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deleteResultResponseDescriptor =
    $convert.base64Decode('ChREZWxldGVSZXN1bHRSZXNwb25zZQ==');
