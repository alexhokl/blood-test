import 'package:fixnum/fixnum.dart';
import 'package:flutter_helper/grpc.dart';
import 'package:protobuf/well_known_types/google/protobuf/timestamp.pb.dart';

import '../proto/bloodtest/v1/report_service.pbgrpc.dart';
import '../proto/bloodtest/v1/result_service.pbgrpc.dart';
import '../proto/bloodtest/v1/test_service.pbgrpc.dart';
import '../proto/bloodtest/v1/types.pb.dart';

export '../proto/bloodtest/v1/test_service.pb.dart'
    show TrendPoint, ListResultsByTestResponse;
export '../proto/bloodtest/v1/types.pb.dart';

/// Thrown when a call to the server fails, carrying a message fit to show the
/// user rather than a raw gRPC status.
class BloodTestException extends ServiceException {
  BloodTestException(super.message, {super.grpcError});
}

/// BloodTestService wraps the gRPC clients of the blood-test server.
///
/// There is no credential here: the server resolves the caller's tailnet
/// address to a user, so being on the tailnet is the credential.
class BloodTestService {
  BloodTestService({this.host = 'localhost', this.port = 8080});

  final String host;
  final int port;

  late final GrpcChannelHolder _channel = GrpcChannelHolder(
    host: host,
    port: port,
  );

  late final ReportServiceClient _reports = ReportServiceClient(
    _channel.channel,
  );
  late final ResultServiceClient _results = ResultServiceClient(
    _channel.channel,
  );
  late final TestServiceClient _tests = TestServiceClient(_channel.channel);

  Future<void> shutdown() => _channel.shutdown();

  /// Runs a call, turning a gRPC failure into a [BloodTestException]. Status
  /// messages name the problem (an unknown test code, a duplicate lab number)
  /// and are safe to show as they are.
  Future<T> _call<T>(Future<T> Function() body) async {
    try {
      return await body();
    } catch (error) {
      final exception = ServiceException.from(error);
      throw BloodTestException(
        exception.message,
        grpcError: exception.grpcError,
      );
    }
  }

  Future<List<Report>> listReports() => _call(
    () async => (await _reports.listReports(ListReportsRequest())).reports,
  );

  Future<Report> getReport(Int64 id) => _call(
    () async => (await _reports.getReport(GetReportRequest()..id = id)).report,
  );

  Future<Report> createReport(Report report) => _call(
    () async =>
        (await _reports.createReport(CreateReportRequest()..report = report))
            .report,
  );

  Future<Report> updateReport(Report report) => _call(
    () async =>
        (await _reports.updateReport(UpdateReportRequest()..report = report))
            .report,
  );

  Future<void> deleteReport(Int64 id) =>
      _call(() => _reports.deleteReport(DeleteReportRequest()..id = id));

  Future<Result> addResult(Int64 reportId, Result result) => _call(
    () async => (await _results.addResult(
      AddResultRequest()
        ..reportId = reportId
        ..result = result,
    )).result,
  );

  Future<Result> updateResult(Result result) => _call(
    () async =>
        (await _results.updateResult(UpdateResultRequest()..result = result))
            .result,
  );

  Future<void> deleteResult(Int64 id) =>
      _call(() => _results.deleteResult(DeleteResultRequest()..id = id));

  Future<List<Test>> listTests() =>
      _call(() async => (await _tests.listTests(ListTestsRequest())).tests);

  Future<ListResultsByTestResponse> listResultsByTest(String code) => _call(
    () => _tests.listResultsByTest(ListResultsByTestRequest()..code = code),
  );
}

/// Converts a local time to a protobuf timestamp.
Timestamp timestampOf(DateTime time) => Timestamp.fromDateTime(time.toUtc());
