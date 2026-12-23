// This is a generated file - do not edit.
//
// Generated from bloodtest/v1/types.proto.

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

@$core.Deprecated('Use resultStatusDescriptor instead')
const ResultStatus$json = {
  '1': 'ResultStatus',
  '2': [
    {'1': 'RESULT_STATUS_UNSPECIFIED', '2': 0},
    {'1': 'RESULT_STATUS_NORMAL', '2': 1},
    {'1': 'RESULT_STATUS_LOW', '2': 2},
    {'1': 'RESULT_STATUS_HIGH', '2': 3},
  ],
};

/// Descriptor for `ResultStatus`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List resultStatusDescriptor = $convert.base64Decode(
    'CgxSZXN1bHRTdGF0dXMSHQoZUkVTVUxUX1NUQVRVU19VTlNQRUNJRklFRBAAEhgKFFJFU1VMVF'
    '9TVEFUVVNfTk9STUFMEAESFQoRUkVTVUxUX1NUQVRVU19MT1cQAhIWChJSRVNVTFRfU1RBVFVT'
    'X0hJR0gQAw==');

@$core.Deprecated('Use testDescriptor instead')
const Test$json = {
  '1': 'Test',
  '2': [
    {'1': 'code', '3': 1, '4': 1, '5': 9, '10': 'code'},
    {'1': 'name', '3': 2, '4': 1, '5': 9, '10': 'name'},
    {'1': 'panel', '3': 3, '4': 1, '5': 9, '10': 'panel'},
    {'1': 'aliases', '3': 4, '4': 3, '5': 9, '10': 'aliases'},
  ],
};

/// Descriptor for `Test`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List testDescriptor = $convert.base64Decode(
    'CgRUZXN0EhIKBGNvZGUYASABKAlSBGNvZGUSEgoEbmFtZRgCIAEoCVIEbmFtZRIUCgVwYW5lbB'
    'gDIAEoCVIFcGFuZWwSGAoHYWxpYXNlcxgEIAMoCVIHYWxpYXNlcw==');

@$core.Deprecated('Use referenceRangeDescriptor instead')
const ReferenceRange$json = {
  '1': 'ReferenceRange',
  '2': [
    {'1': 'low', '3': 1, '4': 1, '5': 1, '9': 0, '10': 'low', '17': true},
    {'1': 'high', '3': 2, '4': 1, '5': 1, '9': 1, '10': 'high', '17': true},
    {'1': 'text', '3': 3, '4': 1, '5': 9, '10': 'text'},
  ],
  '8': [
    {'1': '_low'},
    {'1': '_high'},
  ],
};

/// Descriptor for `ReferenceRange`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List referenceRangeDescriptor = $convert.base64Decode(
    'Cg5SZWZlcmVuY2VSYW5nZRIVCgNsb3cYASABKAFIAFIDbG93iAEBEhcKBGhpZ2gYAiABKAFIAV'
    'IEaGlnaIgBARISCgR0ZXh0GAMgASgJUgR0ZXh0QgYKBF9sb3dCBwoFX2hpZ2g=');

@$core.Deprecated('Use resultDescriptor instead')
const Result$json = {
  '1': 'Result',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 4, '10': 'id'},
    {'1': 'report_id', '3': 2, '4': 1, '5': 4, '10': 'reportId'},
    {'1': 'test_code', '3': 3, '4': 1, '5': 9, '10': 'testCode'},
    {
      '1': 'value_number',
      '3': 4,
      '4': 1,
      '5': 1,
      '9': 0,
      '10': 'valueNumber',
      '17': true
    },
    {'1': 'value_text', '3': 5, '4': 1, '5': 9, '10': 'valueText'},
    {'1': 'unit', '3': 6, '4': 1, '5': 9, '10': 'unit'},
    {
      '1': 'reference',
      '3': 7,
      '4': 1,
      '5': 11,
      '6': '.bloodtest.v1.ReferenceRange',
      '10': 'reference'
    },
    {'1': 'lab_flag', '3': 8, '4': 1, '5': 9, '10': 'labFlag'},
    {'1': 'comment', '3': 9, '4': 1, '5': 9, '10': 'comment'},
    {
      '1': 'status',
      '3': 10,
      '4': 1,
      '5': 14,
      '6': '.bloodtest.v1.ResultStatus',
      '10': 'status'
    },
  ],
  '8': [
    {'1': '_value_number'},
  ],
};

/// Descriptor for `Result`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List resultDescriptor = $convert.base64Decode(
    'CgZSZXN1bHQSDgoCaWQYASABKARSAmlkEhsKCXJlcG9ydF9pZBgCIAEoBFIIcmVwb3J0SWQSGw'
    'oJdGVzdF9jb2RlGAMgASgJUgh0ZXN0Q29kZRImCgx2YWx1ZV9udW1iZXIYBCABKAFIAFILdmFs'
    'dWVOdW1iZXKIAQESHQoKdmFsdWVfdGV4dBgFIAEoCVIJdmFsdWVUZXh0EhIKBHVuaXQYBiABKA'
    'lSBHVuaXQSOgoJcmVmZXJlbmNlGAcgASgLMhwuYmxvb2R0ZXN0LnYxLlJlZmVyZW5jZVJhbmdl'
    'UglyZWZlcmVuY2USGQoIbGFiX2ZsYWcYCCABKAlSB2xhYkZsYWcSGAoHY29tbWVudBgJIAEoCV'
    'IHY29tbWVudBIyCgZzdGF0dXMYCiABKA4yGi5ibG9vZHRlc3QudjEuUmVzdWx0U3RhdHVzUgZz'
    'dGF0dXNCDwoNX3ZhbHVlX251bWJlcg==');

@$core.Deprecated('Use reportDescriptor instead')
const Report$json = {
  '1': 'Report',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 4, '10': 'id'},
    {'1': 'lab', '3': 2, '4': 1, '5': 9, '10': 'lab'},
    {'1': 'lab_number', '3': 3, '4': 1, '5': 9, '10': 'labNumber'},
    {'1': 'specimen', '3': 4, '4': 1, '5': 9, '10': 'specimen'},
    {
      '1': 'collected_at',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'collectedAt'
    },
    {
      '1': 'reported_at',
      '3': 6,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'reportedAt'
    },
    {'1': 'source_file', '3': 7, '4': 1, '5': 9, '10': 'sourceFile'},
    {'1': 'notes', '3': 8, '4': 1, '5': 9, '10': 'notes'},
    {
      '1': 'results',
      '3': 9,
      '4': 3,
      '5': 11,
      '6': '.bloodtest.v1.Result',
      '10': 'results'
    },
  ],
};

/// Descriptor for `Report`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List reportDescriptor = $convert.base64Decode(
    'CgZSZXBvcnQSDgoCaWQYASABKARSAmlkEhAKA2xhYhgCIAEoCVIDbGFiEh0KCmxhYl9udW1iZX'
    'IYAyABKAlSCWxhYk51bWJlchIaCghzcGVjaW1lbhgEIAEoCVIIc3BlY2ltZW4SPQoMY29sbGVj'
    'dGVkX2F0GAUgASgLMhouZ29vZ2xlLnByb3RvYnVmLlRpbWVzdGFtcFILY29sbGVjdGVkQXQSOw'
    'oLcmVwb3J0ZWRfYXQYBiABKAsyGi5nb29nbGUucHJvdG9idWYuVGltZXN0YW1wUgpyZXBvcnRl'
    'ZEF0Eh8KC3NvdXJjZV9maWxlGAcgASgJUgpzb3VyY2VGaWxlEhQKBW5vdGVzGAggASgJUgVub3'
    'RlcxIuCgdyZXN1bHRzGAkgAygLMhQuYmxvb2R0ZXN0LnYxLlJlc3VsdFIHcmVzdWx0cw==');
