// This is a generated file - do not edit.
//
// Generated from bloodtest/v1/test_service.proto.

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

@$core.Deprecated('Use listTestsRequestDescriptor instead')
const ListTestsRequest$json = {
  '1': 'ListTestsRequest',
};

/// Descriptor for `ListTestsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listTestsRequestDescriptor =
    $convert.base64Decode('ChBMaXN0VGVzdHNSZXF1ZXN0');

@$core.Deprecated('Use listTestsResponseDescriptor instead')
const ListTestsResponse$json = {
  '1': 'ListTestsResponse',
  '2': [
    {
      '1': 'tests',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.bloodtest.v1.Test',
      '10': 'tests'
    },
  ],
};

/// Descriptor for `ListTestsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listTestsResponseDescriptor = $convert.base64Decode(
    'ChFMaXN0VGVzdHNSZXNwb25zZRIoCgV0ZXN0cxgBIAMoCzISLmJsb29kdGVzdC52MS5UZXN0Ug'
    'V0ZXN0cw==');

@$core.Deprecated('Use upsertTestRequestDescriptor instead')
const UpsertTestRequest$json = {
  '1': 'UpsertTestRequest',
  '2': [
    {
      '1': 'test',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.bloodtest.v1.Test',
      '10': 'test'
    },
  ],
};

/// Descriptor for `UpsertTestRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List upsertTestRequestDescriptor = $convert.base64Decode(
    'ChFVcHNlcnRUZXN0UmVxdWVzdBImCgR0ZXN0GAEgASgLMhIuYmxvb2R0ZXN0LnYxLlRlc3RSBH'
    'Rlc3Q=');

@$core.Deprecated('Use upsertTestResponseDescriptor instead')
const UpsertTestResponse$json = {
  '1': 'UpsertTestResponse',
  '2': [
    {
      '1': 'test',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.bloodtest.v1.Test',
      '10': 'test'
    },
  ],
};

/// Descriptor for `UpsertTestResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List upsertTestResponseDescriptor = $convert.base64Decode(
    'ChJVcHNlcnRUZXN0UmVzcG9uc2USJgoEdGVzdBgBIAEoCzISLmJsb29kdGVzdC52MS5UZXN0Ug'
    'R0ZXN0');

@$core.Deprecated('Use listResultsByTestRequestDescriptor instead')
const ListResultsByTestRequest$json = {
  '1': 'ListResultsByTestRequest',
  '2': [
    {'1': 'code', '3': 1, '4': 1, '5': 9, '10': 'code'},
    {
      '1': 'from',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'from'
    },
    {
      '1': 'to',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'to'
    },
  ],
};

/// Descriptor for `ListResultsByTestRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listResultsByTestRequestDescriptor = $convert.base64Decode(
    'ChhMaXN0UmVzdWx0c0J5VGVzdFJlcXVlc3QSEgoEY29kZRgBIAEoCVIEY29kZRIuCgRmcm9tGA'
    'IgASgLMhouZ29vZ2xlLnByb3RvYnVmLlRpbWVzdGFtcFIEZnJvbRIqCgJ0bxgDIAEoCzIaLmdv'
    'b2dsZS5wcm90b2J1Zi5UaW1lc3RhbXBSAnRv');

@$core.Deprecated('Use trendPointDescriptor instead')
const TrendPoint$json = {
  '1': 'TrendPoint',
  '2': [
    {
      '1': 'collected_at',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'collectedAt'
    },
    {'1': 'lab', '3': 2, '4': 1, '5': 9, '10': 'lab'},
    {
      '1': 'result',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.bloodtest.v1.Result',
      '10': 'result'
    },
  ],
};

/// Descriptor for `TrendPoint`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List trendPointDescriptor = $convert.base64Decode(
    'CgpUcmVuZFBvaW50Ej0KDGNvbGxlY3RlZF9hdBgBIAEoCzIaLmdvb2dsZS5wcm90b2J1Zi5UaW'
    '1lc3RhbXBSC2NvbGxlY3RlZEF0EhAKA2xhYhgCIAEoCVIDbGFiEiwKBnJlc3VsdBgDIAEoCzIU'
    'LmJsb29kdGVzdC52MS5SZXN1bHRSBnJlc3VsdA==');

@$core.Deprecated('Use listResultsByTestResponseDescriptor instead')
const ListResultsByTestResponse$json = {
  '1': 'ListResultsByTestResponse',
  '2': [
    {
      '1': 'test',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.bloodtest.v1.Test',
      '10': 'test'
    },
    {
      '1': 'points',
      '3': 2,
      '4': 3,
      '5': 11,
      '6': '.bloodtest.v1.TrendPoint',
      '10': 'points'
    },
  ],
};

/// Descriptor for `ListResultsByTestResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listResultsByTestResponseDescriptor = $convert.base64Decode(
    'ChlMaXN0UmVzdWx0c0J5VGVzdFJlc3BvbnNlEiYKBHRlc3QYASABKAsyEi5ibG9vZHRlc3Qudj'
    'EuVGVzdFIEdGVzdBIwCgZwb2ludHMYAiADKAsyGC5ibG9vZHRlc3QudjEuVHJlbmRQb2ludFIG'
    'cG9pbnRz');
