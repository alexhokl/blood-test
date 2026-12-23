// This is a generated file - do not edit.
//
// Generated from bloodtest/v1/result_service.proto.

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

import 'result_service.pb.dart' as $0;

export 'result_service.pb.dart';

/// ResultService manages the results of a report.
@$pb.GrpcServiceName('bloodtest.v1.ResultService')
class ResultServiceClient extends $grpc.Client {
  /// The hostname for this service.
  static const $core.String defaultHost = '';

  /// OAuth scopes needed for the client.
  static const $core.List<$core.String> oauthScopes = [
    '',
  ];

  ResultServiceClient(super.channel, {super.options, super.interceptors});

  /// AddResult adds a result to a report. A report holds at most one result
  /// per test.
  $grpc.ResponseFuture<$0.AddResultResponse> addResult(
    $0.AddResultRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$addResult, request, options: options);
  }

  /// GetResult returns a result.
  $grpc.ResponseFuture<$0.GetResultResponse> getResult(
    $0.GetResultRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getResult, request, options: options);
  }

  /// UpdateResult replaces a result; its report cannot change.
  $grpc.ResponseFuture<$0.UpdateResultResponse> updateResult(
    $0.UpdateResultRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$updateResult, request, options: options);
  }

  /// DeleteResult deletes a result.
  $grpc.ResponseFuture<$0.DeleteResultResponse> deleteResult(
    $0.DeleteResultRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$deleteResult, request, options: options);
  }

  // method descriptors

  static final _$addResult =
      $grpc.ClientMethod<$0.AddResultRequest, $0.AddResultResponse>(
          '/bloodtest.v1.ResultService/AddResult',
          ($0.AddResultRequest value) => value.writeToBuffer(),
          $0.AddResultResponse.fromBuffer);
  static final _$getResult =
      $grpc.ClientMethod<$0.GetResultRequest, $0.GetResultResponse>(
          '/bloodtest.v1.ResultService/GetResult',
          ($0.GetResultRequest value) => value.writeToBuffer(),
          $0.GetResultResponse.fromBuffer);
  static final _$updateResult =
      $grpc.ClientMethod<$0.UpdateResultRequest, $0.UpdateResultResponse>(
          '/bloodtest.v1.ResultService/UpdateResult',
          ($0.UpdateResultRequest value) => value.writeToBuffer(),
          $0.UpdateResultResponse.fromBuffer);
  static final _$deleteResult =
      $grpc.ClientMethod<$0.DeleteResultRequest, $0.DeleteResultResponse>(
          '/bloodtest.v1.ResultService/DeleteResult',
          ($0.DeleteResultRequest value) => value.writeToBuffer(),
          $0.DeleteResultResponse.fromBuffer);
}

@$pb.GrpcServiceName('bloodtest.v1.ResultService')
abstract class ResultServiceBase extends $grpc.Service {
  $core.String get $name => 'bloodtest.v1.ResultService';

  ResultServiceBase() {
    $addMethod($grpc.ServiceMethod<$0.AddResultRequest, $0.AddResultResponse>(
        'AddResult',
        addResult_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.AddResultRequest.fromBuffer(value),
        ($0.AddResultResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.GetResultRequest, $0.GetResultResponse>(
        'GetResult',
        getResult_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.GetResultRequest.fromBuffer(value),
        ($0.GetResultResponse value) => value.writeToBuffer()));
    $addMethod(
        $grpc.ServiceMethod<$0.UpdateResultRequest, $0.UpdateResultResponse>(
            'UpdateResult',
            updateResult_Pre,
            false,
            false,
            ($core.List<$core.int> value) =>
                $0.UpdateResultRequest.fromBuffer(value),
            ($0.UpdateResultResponse value) => value.writeToBuffer()));
    $addMethod(
        $grpc.ServiceMethod<$0.DeleteResultRequest, $0.DeleteResultResponse>(
            'DeleteResult',
            deleteResult_Pre,
            false,
            false,
            ($core.List<$core.int> value) =>
                $0.DeleteResultRequest.fromBuffer(value),
            ($0.DeleteResultResponse value) => value.writeToBuffer()));
  }

  $async.Future<$0.AddResultResponse> addResult_Pre($grpc.ServiceCall $call,
      $async.Future<$0.AddResultRequest> $request) async {
    return addResult($call, await $request);
  }

  $async.Future<$0.AddResultResponse> addResult(
      $grpc.ServiceCall call, $0.AddResultRequest request);

  $async.Future<$0.GetResultResponse> getResult_Pre($grpc.ServiceCall $call,
      $async.Future<$0.GetResultRequest> $request) async {
    return getResult($call, await $request);
  }

  $async.Future<$0.GetResultResponse> getResult(
      $grpc.ServiceCall call, $0.GetResultRequest request);

  $async.Future<$0.UpdateResultResponse> updateResult_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.UpdateResultRequest> $request) async {
    return updateResult($call, await $request);
  }

  $async.Future<$0.UpdateResultResponse> updateResult(
      $grpc.ServiceCall call, $0.UpdateResultRequest request);

  $async.Future<$0.DeleteResultResponse> deleteResult_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.DeleteResultRequest> $request) async {
    return deleteResult($call, await $request);
  }

  $async.Future<$0.DeleteResultResponse> deleteResult(
      $grpc.ServiceCall call, $0.DeleteResultRequest request);
}
