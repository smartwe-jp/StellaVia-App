import 'dart:typed_data';

import 'package:company_api_runtime/company_api_runtime.dart';
import 'package:core_network/core_network.dart';

import '../models/mypage_dtos.dart';

abstract class MyPageRemoteDataSource {
  Future<({List<MyPageOrderInquiryRecordDto> rows, int total})> fetchTradeListings({required int page, int? userId, String? status});
  Future<({List<MyPageApplyRecordDto> rows, int total})> fetchTradeApplications({required int page});
  Future<List<SecondaryMarketHoldingDto>> fetchSecondaryMarketHoldings();
  Future<MyPageAccountStatisticDto> fetchAccountStatistic();
  Future<List<MyPageAssetTrendDto>> fetchAssetTrend({
    required DateTime startDate,
    required DateTime endDate,
  });

  Future<({List<MyPageApplyRecordDto> rows, int total})> fetchFundManagementApplications({
    required int page,
    required int status,
  });
  Future<List<MyPageApplyRecordDto>> fetchApplyList({
    int? startPage,
    int? limit,
    List<int>? statuses,
    int? marketType,
    String? processId,
  });

  Future<void> submitUserWithdraw({required String processId, String? remark});

  Future<List<MyPageOrderInquiryRecordDto>> fetchOrderInquiryList({
    int? userId,
    String? status,
    int startPage = 1,
    int limit = 20,
    bool publicAccess = false,
  });

  Future<List<MyPageInvestmentRecordDto>> fetchInvestmentList({
    int? projectStatus,
    int startPage = 1,
    int limit = 20,
  });

  Future<MyPageProjectBenefitDto> fetchProjectBenefit({
    required String projectId,
  });

  Future<Uint8List> downloadBenefitReport({required String benefitId});

  Future<bool> submitBenefitWithdrawal({required String benefitId});

  Future<void> submitSecondaryMarketCreate({
    required String fromProcessId,
    required int sellNum,
    required int price,
  });

  Future<void> submitSecondaryMarketModify({
    required String id,
    required String fromProcessId,
    required int sellNum,
    required int price,
    required String status,
    int thisTimeSoldNum = 0,
  });

  Future<void> submitSecondaryMarketPurchase({
    required String id,
    required int buyNum,
  });
}

class MyPageRemoteDataSourceImpl implements MyPageRemoteDataSource {
  MyPageRemoteDataSourceImpl(
    CoreHttpClient oaClient, {
    CoreHttpClient? memberClient,
    ApiClusterRouter? clusterRouter,
    UserInvestmentApiClient? apiClient,
  }) : this._(
         clusterRouter:
             clusterRouter ??
             ApiClusterRouter.fromClients(
               oaClient: oaClient,
               memberClient: memberClient,
             ),
         apiClient: apiClient,
       );

  MyPageRemoteDataSourceImpl._({
    required ApiClusterRouter clusterRouter,
    UserInvestmentApiClient? apiClient,
  }) : _apiClient =
           apiClient ??
           UserInvestmentApiClient(
             dioForPath: (String path) {
               return clusterRouter.dioForPath(path);
             },
           );

  final UserInvestmentApiClient _apiClient;

  @override
  Future<({List<MyPageApplyRecordDto> rows, int total})> fetchTradeApplications({required int page}) => _apiClient.fetchApplyPage(startPage: page, limit: 10);

  @override
  Future<({List<MyPageOrderInquiryRecordDto> rows, int total})> fetchTradeListings({required int page, int? userId, String? status}) => _apiClient.fetchOrderInquiryPage(startPage: page, limit: 10, userId: userId, status: status);

  @override
  Future<List<SecondaryMarketHoldingDto>> fetchSecondaryMarketHoldings() => _apiClient.fetchSecondaryMarketHoldings();

  @override
  Future<MyPageAccountStatisticDto> fetchAccountStatistic() async {
    return _apiClient.fetchAccountStatistic();
  }

  @override
  Future<List<MyPageAssetTrendDto>> fetchAssetTrend({
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    return _apiClient.fetchAssetTrend(startDate: startDate, endDate: endDate);
  }

  @override
  Future<({List<MyPageApplyRecordDto> rows, int total})> fetchFundManagementApplications({
    required int page,
    required int status,
  }) =>
      _apiClient.fetchApplyPage(startPage: page, limit: 10, statuses: [status]);

  @override
  Future<List<MyPageApplyRecordDto>> fetchApplyList({
    int? startPage,
    int? limit,
    List<int>? statuses,
    int? marketType,
    String? processId,
  }) async {
    return _apiClient.fetchApplyList(
      startPage: startPage,
      limit: limit,
      statuses: statuses,
      marketType: marketType,
      processId: processId,
    );
  }

  @override
  Future<void> submitUserWithdraw({
    required String processId,
    String? remark,
  }) async {
    await _apiClient.submitUserWithdraw(processId: processId, remark: remark);
  }

  @override
  Future<List<MyPageOrderInquiryRecordDto>> fetchOrderInquiryList({
    int? userId,
    String? status,
    int startPage = 1,
    int limit = 20,
    bool publicAccess = false,
  }) async {
    return _apiClient.fetchOrderInquiryList(
      userId: userId,
      status: status,
      startPage: startPage,
      limit: limit,
      publicAccess: publicAccess,
    );
  }

  @override
  Future<List<MyPageInvestmentRecordDto>> fetchInvestmentList({
    int? projectStatus,
    int startPage = 1,
    int limit = 20,
  }) async {
    return _apiClient.fetchInvestmentList(
      startPage: startPage,
      limit: limit,
      projectStatus: projectStatus,
    );
  }

  @override
  Future<MyPageProjectBenefitDto> fetchProjectBenefit({
    required String projectId,
  }) async {
    return _apiClient.fetchProjectBenefit(projectId: projectId);
  }

  @override
  Future<Uint8List> downloadBenefitReport({required String benefitId}) async {
    return _apiClient.downloadBenefitReport(benefitId: benefitId);
  }

  @override
  Future<bool> submitBenefitWithdrawal({required String benefitId}) async {
    return _apiClient.submitBenefitWithdrawal(benefitId: benefitId);
  }

  @override
  Future<void> submitSecondaryMarketCreate({
    required String fromProcessId,
    required int sellNum,
    required int price,
  }) async {
    await _apiClient.submitSecondaryMarketCreate(
      fromProcessId: fromProcessId,
      sellNum: sellNum,
      price: price,
    );
  }

  @override
  Future<void> submitSecondaryMarketModify({
    required String id,
    required String fromProcessId,
    required int sellNum,
    required int price,
    required String status,
    int thisTimeSoldNum = 0,
  }) async {
    await _apiClient.submitSecondaryMarketModify(
      id: id,
      fromProcessId: fromProcessId,
      sellNum: sellNum,
      price: price,
      status: status,
      thisTimeSoldNum: thisTimeSoldNum,
    );
  }

  @override
  Future<void> submitSecondaryMarketPurchase({
    required String id,
    required int buyNum,
  }) async {
    await _apiClient.submitSecondaryMarketPurchase(id: id, buyNum: buyNum);
  }
}
