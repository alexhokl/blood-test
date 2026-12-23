// This is a generated file - do not edit.
//
// Generated from bloodtest/v1/import_service.proto.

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

import 'import_service.pb.dart' as $0;

export 'import_service.pb.dart';

/// ImportService loads a batch of tests and reports in one transaction. The
/// JSON form of ImportReportsRequest is the file format of the CLI's import
/// and export commands.
@$pb.GrpcServiceName('bloodtest.v1.ImportService')
class ImportServiceClient extends $grpc.Client {
  /// The hostname for this service.
  static const $core.String defaultHost = '';

  /// OAuth scopes needed for the client.
  static const $core.List<$core.String> oauthScopes = [
    '',
  ];

  ImportServiceClient(super.channel, {super.options, super.interceptors});

  /// ImportReports upserts the tests, then merges each report into the one
  /// with the same lab and lab number: a missing report is created, and an
  /// existing one gains only the results for tests it does not hold yet.
  /// Importing the same request twice changes nothing.
  $grpc.ResponseFuture<$0.ImportReportsResponse> importReports(
    $0.ImportReportsRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$importReports, request, options: options);
  }

  // method descriptors

  static final _$importReports =
      $grpc.ClientMethod<$0.ImportReportsRequest, $0.ImportReportsResponse>(
          '/bloodtest.v1.ImportService/ImportReports',
          ($0.ImportReportsRequest value) => value.writeToBuffer(),
          $0.ImportReportsResponse.fromBuffer);
}

@$pb.GrpcServiceName('bloodtest.v1.ImportService')
abstract class ImportServiceBase extends $grpc.Service {
  $core.String get $name => 'bloodtest.v1.ImportService';

  ImportServiceBase() {
    $addMethod(
        $grpc.ServiceMethod<$0.ImportReportsRequest, $0.ImportReportsResponse>(
            'ImportReports',
            importReports_Pre,
            false,
            false,
            ($core.List<$core.int> value) =>
                $0.ImportReportsRequest.fromBuffer(value),
            ($0.ImportReportsResponse value) => value.writeToBuffer()));
  }

  $async.Future<$0.ImportReportsResponse> importReports_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.ImportReportsRequest> $request) async {
    return importReports($call, await $request);
  }

  $async.Future<$0.ImportReportsResponse> importReports(
      $grpc.ServiceCall call, $0.ImportReportsRequest request);
}
