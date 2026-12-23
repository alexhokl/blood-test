// This is a generated file - do not edit.
//
// Generated from bloodtest/v1/import_service.proto.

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

@$core.Deprecated('Use importReportsRequestDescriptor instead')
const ImportReportsRequest$json = {
  '1': 'ImportReportsRequest',
  '2': [
    {
      '1': 'tests',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.bloodtest.v1.Test',
      '10': 'tests'
    },
    {
      '1': 'reports',
      '3': 2,
      '4': 3,
      '5': 11,
      '6': '.bloodtest.v1.Report',
      '10': 'reports'
    },
  ],
};

/// Descriptor for `ImportReportsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List importReportsRequestDescriptor = $convert.base64Decode(
    'ChRJbXBvcnRSZXBvcnRzUmVxdWVzdBIoCgV0ZXN0cxgBIAMoCzISLmJsb29kdGVzdC52MS5UZX'
    'N0UgV0ZXN0cxIuCgdyZXBvcnRzGAIgAygLMhQuYmxvb2R0ZXN0LnYxLlJlcG9ydFIHcmVwb3J0'
    'cw==');

@$core.Deprecated('Use importReportsResponseDescriptor instead')
const ImportReportsResponse$json = {
  '1': 'ImportReportsResponse',
  '2': [
    {'1': 'tests_upserted', '3': 1, '4': 1, '5': 13, '10': 'testsUpserted'},
    {'1': 'reports_created', '3': 2, '4': 1, '5': 13, '10': 'reportsCreated'},
    {'1': 'reports_merged', '3': 3, '4': 1, '5': 13, '10': 'reportsMerged'},
    {'1': 'results_added', '3': 4, '4': 1, '5': 13, '10': 'resultsAdded'},
    {'1': 'results_skipped', '3': 5, '4': 1, '5': 13, '10': 'resultsSkipped'},
  ],
};

/// Descriptor for `ImportReportsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List importReportsResponseDescriptor = $convert.base64Decode(
    'ChVJbXBvcnRSZXBvcnRzUmVzcG9uc2USJQoOdGVzdHNfdXBzZXJ0ZWQYASABKA1SDXRlc3RzVX'
    'BzZXJ0ZWQSJwoPcmVwb3J0c19jcmVhdGVkGAIgASgNUg5yZXBvcnRzQ3JlYXRlZBIlCg5yZXBv'
    'cnRzX21lcmdlZBgDIAEoDVINcmVwb3J0c01lcmdlZBIjCg1yZXN1bHRzX2FkZGVkGAQgASgNUg'
    'xyZXN1bHRzQWRkZWQSJwoPcmVzdWx0c19za2lwcGVkGAUgASgNUg5yZXN1bHRzU2tpcHBlZA==');
