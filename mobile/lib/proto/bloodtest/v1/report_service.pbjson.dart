// This is a generated file - do not edit.
//
// Generated from bloodtest/v1/report_service.proto.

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

@$core.Deprecated('Use createReportRequestDescriptor instead')
const CreateReportRequest$json = {
  '1': 'CreateReportRequest',
  '2': [
    {
      '1': 'report',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.bloodtest.v1.Report',
      '10': 'report'
    },
  ],
};

/// Descriptor for `CreateReportRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createReportRequestDescriptor = $convert.base64Decode(
    'ChNDcmVhdGVSZXBvcnRSZXF1ZXN0EiwKBnJlcG9ydBgBIAEoCzIULmJsb29kdGVzdC52MS5SZX'
    'BvcnRSBnJlcG9ydA==');

@$core.Deprecated('Use createReportResponseDescriptor instead')
const CreateReportResponse$json = {
  '1': 'CreateReportResponse',
  '2': [
    {
      '1': 'report',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.bloodtest.v1.Report',
      '10': 'report'
    },
  ],
};

/// Descriptor for `CreateReportResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createReportResponseDescriptor = $convert.base64Decode(
    'ChRDcmVhdGVSZXBvcnRSZXNwb25zZRIsCgZyZXBvcnQYASABKAsyFC5ibG9vZHRlc3QudjEuUm'
    'Vwb3J0UgZyZXBvcnQ=');

@$core.Deprecated('Use getReportRequestDescriptor instead')
const GetReportRequest$json = {
  '1': 'GetReportRequest',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 4, '10': 'id'},
  ],
};

/// Descriptor for `GetReportRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getReportRequestDescriptor =
    $convert.base64Decode('ChBHZXRSZXBvcnRSZXF1ZXN0Eg4KAmlkGAEgASgEUgJpZA==');

@$core.Deprecated('Use getReportResponseDescriptor instead')
const GetReportResponse$json = {
  '1': 'GetReportResponse',
  '2': [
    {
      '1': 'report',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.bloodtest.v1.Report',
      '10': 'report'
    },
  ],
};

/// Descriptor for `GetReportResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getReportResponseDescriptor = $convert.base64Decode(
    'ChFHZXRSZXBvcnRSZXNwb25zZRIsCgZyZXBvcnQYASABKAsyFC5ibG9vZHRlc3QudjEuUmVwb3'
    'J0UgZyZXBvcnQ=');

@$core.Deprecated('Use listReportsRequestDescriptor instead')
const ListReportsRequest$json = {
  '1': 'ListReportsRequest',
  '2': [
    {
      '1': 'from',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'from'
    },
    {
      '1': 'to',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'to'
    },
  ],
};

/// Descriptor for `ListReportsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listReportsRequestDescriptor = $convert.base64Decode(
    'ChJMaXN0UmVwb3J0c1JlcXVlc3QSLgoEZnJvbRgBIAEoCzIaLmdvb2dsZS5wcm90b2J1Zi5UaW'
    '1lc3RhbXBSBGZyb20SKgoCdG8YAiABKAsyGi5nb29nbGUucHJvdG9idWYuVGltZXN0YW1wUgJ0'
    'bw==');

@$core.Deprecated('Use listReportsResponseDescriptor instead')
const ListReportsResponse$json = {
  '1': 'ListReportsResponse',
  '2': [
    {
      '1': 'reports',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.bloodtest.v1.Report',
      '10': 'reports'
    },
  ],
};

/// Descriptor for `ListReportsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listReportsResponseDescriptor = $convert.base64Decode(
    'ChNMaXN0UmVwb3J0c1Jlc3BvbnNlEi4KB3JlcG9ydHMYASADKAsyFC5ibG9vZHRlc3QudjEuUm'
    'Vwb3J0UgdyZXBvcnRz');

@$core.Deprecated('Use updateReportRequestDescriptor instead')
const UpdateReportRequest$json = {
  '1': 'UpdateReportRequest',
  '2': [
    {
      '1': 'report',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.bloodtest.v1.Report',
      '10': 'report'
    },
  ],
};

/// Descriptor for `UpdateReportRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateReportRequestDescriptor = $convert.base64Decode(
    'ChNVcGRhdGVSZXBvcnRSZXF1ZXN0EiwKBnJlcG9ydBgBIAEoCzIULmJsb29kdGVzdC52MS5SZX'
    'BvcnRSBnJlcG9ydA==');

@$core.Deprecated('Use updateReportResponseDescriptor instead')
const UpdateReportResponse$json = {
  '1': 'UpdateReportResponse',
  '2': [
    {
      '1': 'report',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.bloodtest.v1.Report',
      '10': 'report'
    },
  ],
};

/// Descriptor for `UpdateReportResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateReportResponseDescriptor = $convert.base64Decode(
    'ChRVcGRhdGVSZXBvcnRSZXNwb25zZRIsCgZyZXBvcnQYASABKAsyFC5ibG9vZHRlc3QudjEuUm'
    'Vwb3J0UgZyZXBvcnQ=');

@$core.Deprecated('Use deleteReportRequestDescriptor instead')
const DeleteReportRequest$json = {
  '1': 'DeleteReportRequest',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 4, '10': 'id'},
  ],
};

/// Descriptor for `DeleteReportRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deleteReportRequestDescriptor = $convert
    .base64Decode('ChNEZWxldGVSZXBvcnRSZXF1ZXN0Eg4KAmlkGAEgASgEUgJpZA==');

@$core.Deprecated('Use deleteReportResponseDescriptor instead')
const DeleteReportResponse$json = {
  '1': 'DeleteReportResponse',
};

/// Descriptor for `DeleteReportResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deleteReportResponseDescriptor =
    $convert.base64Decode('ChREZWxldGVSZXBvcnRSZXNwb25zZQ==');
