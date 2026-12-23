// This is a generated file - do not edit.
//
// Generated from bloodtest/v1/report_service.proto.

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

import 'report_service.pb.dart' as $0;

export 'report_service.pb.dart';

/// ReportService manages reports of the calling user.
@$pb.GrpcServiceName('bloodtest.v1.ReportService')
class ReportServiceClient extends $grpc.Client {
  /// The hostname for this service.
  static const $core.String defaultHost = '';

  /// OAuth scopes needed for the client.
  static const $core.List<$core.String> oauthScopes = [
    '',
  ];

  ReportServiceClient(super.channel, {super.options, super.interceptors});

  /// CreateReport creates a report together with its results.
  $grpc.ResponseFuture<$0.CreateReportResponse> createReport(
    $0.CreateReportRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$createReport, request, options: options);
  }

  /// GetReport returns a report with its results.
  $grpc.ResponseFuture<$0.GetReportResponse> getReport(
    $0.GetReportRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getReport, request, options: options);
  }

  /// ListReports returns reports with their results, oldest first.
  $grpc.ResponseFuture<$0.ListReportsResponse> listReports(
    $0.ListReportsRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$listReports, request, options: options);
  }

  /// UpdateReport replaces the header fields of a report; results are left
  /// alone (use ResultService for them).
  $grpc.ResponseFuture<$0.UpdateReportResponse> updateReport(
    $0.UpdateReportRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$updateReport, request, options: options);
  }

  /// DeleteReport deletes a report and its results.
  $grpc.ResponseFuture<$0.DeleteReportResponse> deleteReport(
    $0.DeleteReportRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$deleteReport, request, options: options);
  }

  // method descriptors

  static final _$createReport =
      $grpc.ClientMethod<$0.CreateReportRequest, $0.CreateReportResponse>(
          '/bloodtest.v1.ReportService/CreateReport',
          ($0.CreateReportRequest value) => value.writeToBuffer(),
          $0.CreateReportResponse.fromBuffer);
  static final _$getReport =
      $grpc.ClientMethod<$0.GetReportRequest, $0.GetReportResponse>(
          '/bloodtest.v1.ReportService/GetReport',
          ($0.GetReportRequest value) => value.writeToBuffer(),
          $0.GetReportResponse.fromBuffer);
  static final _$listReports =
      $grpc.ClientMethod<$0.ListReportsRequest, $0.ListReportsResponse>(
          '/bloodtest.v1.ReportService/ListReports',
          ($0.ListReportsRequest value) => value.writeToBuffer(),
          $0.ListReportsResponse.fromBuffer);
  static final _$updateReport =
      $grpc.ClientMethod<$0.UpdateReportRequest, $0.UpdateReportResponse>(
          '/bloodtest.v1.ReportService/UpdateReport',
          ($0.UpdateReportRequest value) => value.writeToBuffer(),
          $0.UpdateReportResponse.fromBuffer);
  static final _$deleteReport =
      $grpc.ClientMethod<$0.DeleteReportRequest, $0.DeleteReportResponse>(
          '/bloodtest.v1.ReportService/DeleteReport',
          ($0.DeleteReportRequest value) => value.writeToBuffer(),
          $0.DeleteReportResponse.fromBuffer);
}

@$pb.GrpcServiceName('bloodtest.v1.ReportService')
abstract class ReportServiceBase extends $grpc.Service {
  $core.String get $name => 'bloodtest.v1.ReportService';

  ReportServiceBase() {
    $addMethod(
        $grpc.ServiceMethod<$0.CreateReportRequest, $0.CreateReportResponse>(
            'CreateReport',
            createReport_Pre,
            false,
            false,
            ($core.List<$core.int> value) =>
                $0.CreateReportRequest.fromBuffer(value),
            ($0.CreateReportResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.GetReportRequest, $0.GetReportResponse>(
        'GetReport',
        getReport_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.GetReportRequest.fromBuffer(value),
        ($0.GetReportResponse value) => value.writeToBuffer()));
    $addMethod(
        $grpc.ServiceMethod<$0.ListReportsRequest, $0.ListReportsResponse>(
            'ListReports',
            listReports_Pre,
            false,
            false,
            ($core.List<$core.int> value) =>
                $0.ListReportsRequest.fromBuffer(value),
            ($0.ListReportsResponse value) => value.writeToBuffer()));
    $addMethod(
        $grpc.ServiceMethod<$0.UpdateReportRequest, $0.UpdateReportResponse>(
            'UpdateReport',
            updateReport_Pre,
            false,
            false,
            ($core.List<$core.int> value) =>
                $0.UpdateReportRequest.fromBuffer(value),
            ($0.UpdateReportResponse value) => value.writeToBuffer()));
    $addMethod(
        $grpc.ServiceMethod<$0.DeleteReportRequest, $0.DeleteReportResponse>(
            'DeleteReport',
            deleteReport_Pre,
            false,
            false,
            ($core.List<$core.int> value) =>
                $0.DeleteReportRequest.fromBuffer(value),
            ($0.DeleteReportResponse value) => value.writeToBuffer()));
  }

  $async.Future<$0.CreateReportResponse> createReport_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.CreateReportRequest> $request) async {
    return createReport($call, await $request);
  }

  $async.Future<$0.CreateReportResponse> createReport(
      $grpc.ServiceCall call, $0.CreateReportRequest request);

  $async.Future<$0.GetReportResponse> getReport_Pre($grpc.ServiceCall $call,
      $async.Future<$0.GetReportRequest> $request) async {
    return getReport($call, await $request);
  }

  $async.Future<$0.GetReportResponse> getReport(
      $grpc.ServiceCall call, $0.GetReportRequest request);

  $async.Future<$0.ListReportsResponse> listReports_Pre($grpc.ServiceCall $call,
      $async.Future<$0.ListReportsRequest> $request) async {
    return listReports($call, await $request);
  }

  $async.Future<$0.ListReportsResponse> listReports(
      $grpc.ServiceCall call, $0.ListReportsRequest request);

  $async.Future<$0.UpdateReportResponse> updateReport_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.UpdateReportRequest> $request) async {
    return updateReport($call, await $request);
  }

  $async.Future<$0.UpdateReportResponse> updateReport(
      $grpc.ServiceCall call, $0.UpdateReportRequest request);

  $async.Future<$0.DeleteReportResponse> deleteReport_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.DeleteReportRequest> $request) async {
    return deleteReport($call, await $request);
  }

  $async.Future<$0.DeleteReportResponse> deleteReport(
      $grpc.ServiceCall call, $0.DeleteReportRequest request);
}
