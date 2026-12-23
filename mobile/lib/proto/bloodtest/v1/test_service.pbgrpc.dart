// This is a generated file - do not edit.
//
// Generated from bloodtest/v1/test_service.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:async' as $async;
import 'dart:core' as $core;

import 'package:grpc/service_api.dart' as $grpc;
import 'package:protobuf/protobuf.dart' as $pb;

import 'test_service.pb.dart' as $0;

export 'test_service.pb.dart';

/// TestService manages the test catalogue and reads results by test.
@$pb.GrpcServiceName('bloodtest.v1.TestService')
class TestServiceClient extends $grpc.Client {
  /// The hostname for this service.
  static const $core.String defaultHost = '';

  /// OAuth scopes needed for the client.
  static const $core.List<$core.String> oauthScopes = [
    '',
  ];

  TestServiceClient(super.channel, {super.options, super.interceptors});

  /// ListTests returns the catalogue, ordered by panel then name.
  $grpc.ResponseFuture<$0.ListTestsResponse> listTests(
    $0.ListTestsRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$listTests, request, options: options);
  }

  /// UpsertTest creates a test or replaces the one with the same code.
  $grpc.ResponseFuture<$0.UpsertTestResponse> upsertTest(
    $0.UpsertTestRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$upsertTest, request, options: options);
  }

  /// ListResultsByTest returns the results of one test, oldest first.
  $grpc.ResponseFuture<$0.ListResultsByTestResponse> listResultsByTest(
    $0.ListResultsByTestRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$listResultsByTest, request, options: options);
  }

  // method descriptors

  static final _$listTests =
      $grpc.ClientMethod<$0.ListTestsRequest, $0.ListTestsResponse>(
          '/bloodtest.v1.TestService/ListTests',
          ($0.ListTestsRequest value) => value.writeToBuffer(),
          $0.ListTestsResponse.fromBuffer);
  static final _$upsertTest =
      $grpc.ClientMethod<$0.UpsertTestRequest, $0.UpsertTestResponse>(
          '/bloodtest.v1.TestService/UpsertTest',
          ($0.UpsertTestRequest value) => value.writeToBuffer(),
          $0.UpsertTestResponse.fromBuffer);
  static final _$listResultsByTest = $grpc.ClientMethod<
          $0.ListResultsByTestRequest, $0.ListResultsByTestResponse>(
      '/bloodtest.v1.TestService/ListResultsByTest',
      ($0.ListResultsByTestRequest value) => value.writeToBuffer(),
      $0.ListResultsByTestResponse.fromBuffer);
}

@$pb.GrpcServiceName('bloodtest.v1.TestService')
abstract class TestServiceBase extends $grpc.Service {
  $core.String get $name => 'bloodtest.v1.TestService';

  TestServiceBase() {
    $addMethod($grpc.ServiceMethod<$0.ListTestsRequest, $0.ListTestsResponse>(
        'ListTests',
        listTests_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.ListTestsRequest.fromBuffer(value),
        ($0.ListTestsResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.UpsertTestRequest, $0.UpsertTestResponse>(
        'UpsertTest',
        upsertTest_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.UpsertTestRequest.fromBuffer(value),
        ($0.UpsertTestResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.ListResultsByTestRequest,
            $0.ListResultsByTestResponse>(
        'ListResultsByTest',
        listResultsByTest_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.ListResultsByTestRequest.fromBuffer(value),
        ($0.ListResultsByTestResponse value) => value.writeToBuffer()));
  }

  $async.Future<$0.ListTestsResponse> listTests_Pre($grpc.ServiceCall $call,
      $async.Future<$0.ListTestsRequest> $request) async {
    return listTests($call, await $request);
  }

  $async.Future<$0.ListTestsResponse> listTests(
      $grpc.ServiceCall call, $0.ListTestsRequest request);

  $async.Future<$0.UpsertTestResponse> upsertTest_Pre($grpc.ServiceCall $call,
      $async.Future<$0.UpsertTestRequest> $request) async {
    return upsertTest($call, await $request);
  }

  $async.Future<$0.UpsertTestResponse> upsertTest(
      $grpc.ServiceCall call, $0.UpsertTestRequest request);

  $async.Future<$0.ListResultsByTestResponse> listResultsByTest_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.ListResultsByTestRequest> $request) async {
    return listResultsByTest($call, await $request);
  }

  $async.Future<$0.ListResultsByTestResponse> listResultsByTest(
      $grpc.ServiceCall call, $0.ListResultsByTestRequest request);
}
