import 'dart:developer';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:lazygarden/data/models/my_lawn_detail_model.dart';
import 'package:lazygarden/data/models/notification_model.dart';
import 'package:lazygarden/data/models/pesticides_model.dart';
import 'package:lazygarden/data/models/planner_model.dart';
import 'package:lazygarden/data/models/statistics_model.dart';

import '../../utils/all_imports.dart';
import '../../utils/app_utils.dart';

import '../models/lawn_detail_model.dart';
import '../models/pesticides_diary_model.dart';
import '../models/upcoming_task_model.dart';
import '../models/user_model.dart';
import '../shared/data_response.dart';
import '../shared/list_response.dart';
import 'api_constants.dart';
import 'base_client.dart';
import 'package:dio/dio.dart' as dio;

class ApiProvider {
  static final ApiProvider _singleton = ApiProvider._internal();
  static late BaseClient _baseClient;

  factory ApiProvider() {
    return _singleton;
  }

  ApiProvider._internal() {
    _baseClient = BaseClient();
  }

  /// ------------------------- auth apis ------------------------------------
  Future<DataResponse<UserModel?>> loginApi(
    final Map<String, dynamic> body,
  ) async {
    ApiRequest apiRequest = ApiRequest(
      url: ApiConstants.login,
      requestType: RequestType.post,
      body: body,
    );
    try {
      var response = await _baseClient.handleRequest(apiRequest);

      return DataResponse.fromJson(
        response,
        (data) => UserModel.fromJson(data),
      );
    } catch (e) {
      final res = (e as dynamic).response;
      if (res != null) {
        return DataResponse.fromJson(res?.data, (data) => null);
      }
      return DataResponse(message: e.toString());
    }
  }


  ///SignUp=====
  Future<DataResponse<UserModel?>> signUp(
    UserModel userModal,
    String imagePath,
  ) async {
    Utils.showLoading();
    Map<String, dynamic> body = userModal.toJson();

    if (imagePath.isNotEmpty) {
      body['image'] = await dio.MultipartFile.fromFile(
        imagePath,
        filename: imagePath.split('/').last,
      );
    }
    ApiRequest apiRequest = ApiRequest(
      url: ApiConstants.signup,
      requestType: RequestType.post,
      body: body,
    );
    try {
      var response = await _baseClient.handleRequest(apiRequest);
      Utils.hideLoading();
      return DataResponse.fromJson(
        response,
        (data) => UserModel.fromJson(data),
      );
    } catch (e, err) {
      debugPrint("erorrrr========>${err}");
      Utils.hideLoading();
      final res = (e as dynamic).response;
      if (res != null) {
        return DataResponse.fromJson(res?.data, (data) => null);
      }
      return DataResponse(message: e.toString());
    }
  }

  /// fileUpload

  Future<ListResponse<LawnDetailModel?>> getQuestionList() async {
    ApiRequest apiRequest = ApiRequest(
      url: ApiConstants.questionList,
      requestType: RequestType.get,
    );
    try {
      var response = await _baseClient.handleRequest(apiRequest);
      return ListResponse.fromJson(
        response,
        (data) => LawnDetailModel.fromJson(data),
      );
    } catch (e) {
      final res = (e as dynamic).response;
      if (res != null) {
        return ListResponse.fromJson(res?.data, (data) => null);
      }
      return ListResponse(message: e.toString());
    }
  }

  Future<DataResponse<UserModel?>> getLink() async {
    ApiRequest apiRequest = ApiRequest(
      url: ApiConstants.getLink,
      requestType: RequestType.get,
    );
    try {
      var response = await _baseClient.handleRequest(apiRequest);
      return DataResponse.fromJson(
        response,
        (data) => UserModel.fromJson(data),
      );
    } catch (e) {
      final res = (e as dynamic).response;
      if (res != null) {
        return DataResponse.fromJson(res?.data, (data) => null);
      }
      return DataResponse(message: e.toString());
    }
  }

  Future<ListResponse<MyLawnDetailModel?>> myLawnDetail() async {
    ApiRequest apiRequest = ApiRequest(
      url: ApiConstants.myLawnDetails,
      requestType: RequestType.get,
    );
    try {
      var response = await _baseClient.handleRequest(apiRequest);
      return ListResponse.fromJson(
        response,
        (data) => MyLawnDetailModel.fromJson(data),
      );
    } catch (e) {
      final res = (e as dynamic).response;
      if (res != null) {
        return ListResponse.fromJson(res?.data, (data) => null);
      }
      return ListResponse(message: e.toString());
    }
  }

  Future<DataResponse<Object?>> addLawnDetail({
    required Map<String, dynamic> body,
  }) async {
    ApiRequest apiRequest = ApiRequest(
      url: ApiConstants.addLawnDetails,
      requestType: RequestType.raw,
      body: body,
    );
    try {
      var response = await _baseClient.handleRequest(apiRequest);

      return DataResponse.fromJson(response, (data) => data);
    } catch (e) {
      final res = (e as dynamic).response;
      if (res != null) {
        return DataResponse.fromJson(res?.data, (data) => null);
      }
      return DataResponse(message: e.toString());
    }
  }

  Future<DataResponse<UserModel?>> imageUpload(String imagePath) async {
    Map<String, dynamic> body = {};

    if (imagePath.isNotEmpty) {
      body['image'] = await dio.MultipartFile.fromFile(
        imagePath,
        filename: imagePath.split('/').last,
      );
    }
    ApiRequest apiRequest = ApiRequest(
      url: ApiConstants.imageUpload,
      requestType: RequestType.post,
      body: body,
    );
    try {
      var response = await _baseClient.handleRequest(apiRequest);

      return DataResponse.fromJson(
        response,
        (data) => UserModel.fromJson(data),
      );
    } catch (e) {
      final res = (e as dynamic).response;
      if (res != null) {
        return DataResponse.fromJson(res?.data, (data) => null);
      }
      return DataResponse(message: e.toString());
    }
  }

  Future<DataResponse<UserModel?>> uploadTaskImages(String imagePath) async {
    Map<String, dynamic> body = {};

    if (imagePath.isNotEmpty) {
      body['image'] = await dio.MultipartFile.fromFile(
        imagePath,
        filename: imagePath.split('/').last,
      );
    }
    ApiRequest apiRequest = ApiRequest(
      url: ApiConstants.uploadTaskImages,
      requestType: RequestType.post,
      body: body,
    );
    try {
      var response = await _baseClient.handleRequest(apiRequest);

      return DataResponse.fromJson(
        response,
        (data) => UserModel.fromJson(data),
      );
    } catch (e) {
      final res = (e as dynamic).response;
      if (res != null) {
        return DataResponse.fromJson(res?.data, (data) => null);
      }
      return DataResponse(message: e.toString());
    }
  }

  Future<DataResponse<Object?>> addTask({
    required Map<String, dynamic> body,
  }) async {
    ApiRequest apiRequest = ApiRequest(
      url: ApiConstants.addTask,
      requestType: RequestType.raw,
      body: body,
    );
    try {
      var response = await _baseClient.handleRequest(apiRequest);

      return DataResponse.fromJson(response, (data) => data);
    } catch (e) {
      final res = (e as dynamic).response;
      if (res != null) {
        return DataResponse.fromJson(res?.data, (data) => null);
      }
      return DataResponse(message: e.toString());
    }
  }

  Future<DataResponse<Object?>> updateWaterRequired({
    required Map<String, dynamic> body,
  }) async {
    ApiRequest apiRequest = ApiRequest(
      url: ApiConstants.waterRequiredUpdate,
      requestType: RequestType.post,
      body: body,
    );
    try {
      var response = await _baseClient.handleRequest(apiRequest);

      return DataResponse.fromJson(response, (data) => data);
    } catch (e) {
      final res = (e as dynamic).response;
      if (res != null) {
        return DataResponse.fromJson(res?.data, (data) => null);
      }
      return DataResponse(message: e.toString());
    }
  }

  Future<DataResponse<Object?>> contactUs({
    required Map<String, dynamic> body,
  }) async {
    ApiRequest apiRequest = ApiRequest(
      url: ApiConstants.contactUs,
      requestType: RequestType.post,
      body: body,
    );
    try {
      var response = await _baseClient.handleRequest(apiRequest);

      return DataResponse.fromJson(response, (data) => data);
    } catch (e) {
      final res = (e as dynamic).response;
      if (res != null) {
        return DataResponse.fromJson(res?.data, (data) => null);
      }
      return DataResponse(message: e.toString());
    }
  }

  Future<DataResponse<UserModel?>> addLink({
    required Map<String, dynamic> body,
  }) async {
    ApiRequest apiRequest = ApiRequest(
      url: ApiConstants.addLink,
      requestType: RequestType.post,
      body: body,
    );
    try {
      var response = await _baseClient.handleRequest(apiRequest);

      return DataResponse.fromJson(
        response,
        (data) => UserModel.fromJson(data),
      );
    } catch (e) {
      final res = (e as dynamic).response;
      if (res != null) {
        return DataResponse.fromJson(res?.data, (data) => null);
      }
      return DataResponse(message: e.toString());
    }
  }

  Future<DataResponse<Object?>> editLawnDetail({
    required Map<String, dynamic> body,
    String? imagePath,
  }) async {
    ApiRequest apiRequest = ApiRequest(
      url: ApiConstants.editLawnDetails,
      requestType: RequestType.raw,
      body: body,
    );
    try {
      var response = await _baseClient.handleRequest(apiRequest);

      return DataResponse.fromJson(response, (data) => data);
    } catch (e) {
      final res = (e as dynamic).response;
      if (res != null) {
        return DataResponse.fromJson(res?.data, (data) => null);
      }
      return DataResponse(message: e.toString());
    }
  }

  Future<DataResponse<UserModel?>> updateNewsLatter({
    required Map<String, dynamic> body,
    String? imagePath,
  }) async {
    ApiRequest apiRequest = ApiRequest(
      url: ApiConstants.updateNewsletter,
      requestType: RequestType.post,
      body: body,
    );
    try {
      var response = await _baseClient.handleRequest(apiRequest);

      return DataResponse.fromJson(
        response,
        (data) => UserModel.fromJson(data),
      );
    } catch (e) {
      final res = (e as dynamic).response;
      if (res != null) {
        return DataResponse.fromJson(res?.data, (data) => null);
      }
      return DataResponse(message: e.toString());
    }
  }

  Future<ListResponse<StatisticsModel?>> getStatistics({
    required Map<String, dynamic> body,
  }) async {
    ApiRequest apiRequest = ApiRequest(
      url: ApiConstants.getStatistics,
      requestType: RequestType.post,
      body: body,
    );
    try {
      var response = await _baseClient.handleRequest(apiRequest);

      return ListResponse.fromJson(
        response,
        (data) => StatisticsModel.fromJson(data),
      );
    } catch (e) {
      final res = (e as dynamic).response;
      if (res != null) {
        return ListResponse.fromJson(res?.data, (data) => null);
      }
      return ListResponse(message: e.toString());
    }
  }

  Future<DataResponse<PlannerModel?>> getPlanner({
    required Map<String, dynamic> body,
  }) async {
    ApiRequest apiRequest = ApiRequest(
      url: ApiConstants.getPlannerByYear,
      requestType: RequestType.post,
      body: body,
    );
    try {
      var response = await _baseClient.handleRequest(apiRequest);

      return DataResponse.fromJson(
        response,
        (data) => PlannerModel.fromJson(data),
      );
    } catch (e) {
      final res = (e as dynamic).response;
      if (res != null) {
        return DataResponse.fromJson(res?.data, (data) => null);
      }
      return DataResponse(message: e.toString());
    }
  }

  Future<DataResponse<UserModel?>> homeApi(value) async {
    ApiRequest apiRequest = ApiRequest(
      url: "${ApiConstants.homeApi}?qpf=$value",
      requestType: RequestType.get,
    );
    try {
      var response = await _baseClient.handleRequest(apiRequest);
      return DataResponse.fromJson(
        response,
        (data) => UserModel.fromJson(data),
      );
    } catch (e) {
      final res = (e as dynamic).response;
      if (res != null) {
        return DataResponse.fromJson(res?.data, (data) => null);
      }
      return DataResponse(message: e.toString());
    }
  }

  Future<ListResponse<UpComingTaskModel?>> getUpComingTask() async {
    ApiRequest apiRequest = ApiRequest(
      url: ApiConstants.getUpcomingTasks,
      requestType: RequestType.get,
    );
    try {
      var response = await _baseClient.handleRequest(apiRequest);
      return ListResponse.fromJson(
        response,
        (data) => UpComingTaskModel.fromJson(data),
      );
    } catch (e) {
      final res = (e as dynamic).response;
      if (res != null) {
        return ListResponse.fromJson(res?.data, (data) => null);
      }
      return ListResponse(message: e.toString());
    }
  }

  Future<ListResponse<UserModel?>> socialMediaLink() async {
    ApiRequest apiRequest = ApiRequest(
      url: ApiConstants.socialMediaLinks,
      requestType: RequestType.get,
    );
    try {
      var response = await _baseClient.handleRequest(apiRequest);
      return ListResponse.fromJson(
        response,
        (data) => UserModel.fromJson(data),
      );
    } catch (e) {
      final res = (e as dynamic).response;
      if (res != null) {
        return ListResponse.fromJson(res?.data, (data) => null);
      }
      return ListResponse(message: e.toString());
    }
  }

  Future<ListResponse<UserModel?>> getGalleryImage() async {
    ApiRequest apiRequest = ApiRequest(
      url: ApiConstants.getGallary,
      requestType: RequestType.get,
    );
    try {
      var response = await _baseClient.handleRequest(apiRequest);
      return ListResponse.fromJson(
        response,
        (data) => UserModel.fromJson(data),
      );
    } catch (e) {
      final res = (e as dynamic).response;
      if (res != null) {
        return ListResponse.fromJson(res?.data, (data) => null);
      }
      return ListResponse(message: e.toString());
    }
  }

  /// ------------------------- profile apis ------------------------------------

  Future<DataResponse<UserModel?>> getProfile() async {
    ApiRequest apiRequest = ApiRequest(
      url: ApiConstants.getProfile,
      requestType: RequestType.get,
    );
    try {
      var response = await _baseClient.handleRequest(apiRequest);
      return DataResponse.fromJson(
        response,
        (data) => UserModel.fromJson(data),
      );
    } catch (e) {
      final res = (e as dynamic).response;
      if (res != null) {
        return DataResponse.fromJson(res?.data, (data) => null);
      }
      return DataResponse(message: e.toString());
    }
  }

  Future<ListResponse<NotificationModel?>> getNotificationList() async {
    ApiRequest apiRequest = ApiRequest(
      url: ApiConstants.notificationList,
      requestType: RequestType.get,
    );
    try {
      var response = await _baseClient.handleRequest(apiRequest);
      return ListResponse.fromJson(
        response,
        (data) => NotificationModel.fromJson(data),
      );
    } catch (e) {
      final res = (e as dynamic).response;
      if (res != null) {
        return ListResponse.fromJson(res?.data, (data) => null);
      }
      return ListResponse(message: e.toString());
    }
  }

  /// Edit Parent Profile ====
  Future<DataResponse<UserModel?>> editProfile({
    required Map<String, dynamic> body,
    String? imagePath,
  }) async {
    if ((imagePath ?? "").isNotEmpty && !(imagePath ?? "").contains("http")) {
      body['image'] = await dio.MultipartFile.fromFile(
        imagePath ?? "",
        filename: (imagePath ?? "").split('/').last,
      );
    }
    ApiRequest apiRequest = ApiRequest(
      url: ApiConstants.updateProfile,
      requestType: RequestType.post,
      body: body,
    );
    try {
      var response = await _baseClient.handleRequest(apiRequest);

      return DataResponse.fromJson(
        response,
        (data) => UserModel.fromJson(data),
      );
    } catch (e) {
      final res = (e as dynamic).response;
      if (res != null) {
        return DataResponse.fromJson(res?.data, (data) => null);
      }
      return DataResponse(message: e.toString());
    }
  }

  ///LogOut ====////
  Future<DataResponse<Object?>> signOutApi() async {
    final Map<String, dynamic> body = {};

    ApiRequest apiRequest = ApiRequest(
      url: ApiConstants.logout,
      requestType: RequestType.post,
      body: body,
    );

    try {
      var response = await _baseClient.handleRequest(apiRequest);

      return DataResponse.fromJson(response, (data) => data);
    } catch (e) {
      final res = (e as dynamic).response;
      if (res != null) {
        return DataResponse.fromJson(res?.data, (data) => null);
      }
      return DataResponse(message: e.toString());
    }
  }

  Future<DataResponse<Object?>> deleteAccountApi() async {
    final Map<String, dynamic> body = {};

    ApiRequest apiRequest = ApiRequest(
      url: ApiConstants.deleteAccount,
      requestType: RequestType.post,
      body: body,
    );

    try {
      var response = await _baseClient.handleRequest(apiRequest);

      return DataResponse.fromJson(response, (data) => data);
    } catch (e) {
      final res = (e as dynamic).response;
      if (res != null) {
        return DataResponse.fromJson(res?.data, (data) => null);
      }
      return DataResponse(message: e.toString());
    }
  }

  Future<DataResponse<UserModel?>> changePassword(
    final Map<String, dynamic> body,
  ) async {
    ApiRequest apiRequest = ApiRequest(
      url: ApiConstants.changePassword,
      requestType: RequestType.post,
      body: body,
    );
    try {
      var response = await _baseClient.handleRequest(apiRequest);

      return DataResponse.fromJson(response, (data) => null);
    } catch (e) {
      final res = (e as dynamic).response;
      if (res != null) {
        return DataResponse.fromJson(res?.data, (data) => null);
      }
      return DataResponse(message: e.toString());
    }
  }

  Future<DataResponse<Object?>> pesticidesUpdate(
    final Map<String, dynamic> body,
  ) async {
    ApiRequest apiRequest = ApiRequest(
      url: ApiConstants.updateUserPesticidePurchase,
      requestType: RequestType.post,
      body: body,
    );
    try {
      var response = await _baseClient.handleRequest(apiRequest);

      return DataResponse.fromJson(response, (data) => null);
    } catch (e) {
      final res = (e as dynamic).response;
      if (res != null) {
        return DataResponse.fromJson(res?.data, (data) => null);
      }
      return DataResponse(message: e.toString());
    }
  }

  Future<DataResponse<Object?>> workDiaryUpdate(
    final Map<String, dynamic> body,
  ) async {
    ApiRequest apiRequest = ApiRequest(
      url: ApiConstants.editDiaryRecord,
      requestType: RequestType.post,
      body: body,
    );
    try {
      var response = await _baseClient.handleRequest(apiRequest);

      return DataResponse.fromJson(response, (data) => null);
    } catch (e) {
      final res = (e as dynamic).response;
      if (res != null) {
        return DataResponse.fromJson(res?.data, (data) => null);
      }
      return DataResponse(message: e.toString());
    }
  }

  Future<DataResponse<Object?>> addWorkDiary(
    final Map<String, dynamic> body,
  ) async {
    ApiRequest apiRequest = ApiRequest(
      url: ApiConstants.addOwnDiaryFertilizer,
      requestType: RequestType.post,
      body: body,
    );
    try {
      var response = await _baseClient.handleRequest(apiRequest);

      return DataResponse.fromJson(response, (data) => null);
    } catch (e) {
      final res = (e as dynamic).response;
      if (res != null) {
        return DataResponse.fromJson(res?.data, (data) => null);
      }
      return DataResponse(message: e.toString());
    }
  }

  Future<DataResponse<Object?>> updateRecommendationFertilizer(
    final Map<String, dynamic> body,
  ) async {
    ApiRequest apiRequest = ApiRequest(
      url: ApiConstants.pesticideRecommendationUpdate,
      requestType: RequestType.post,
      body: body,
    );
    try {
      var response = await _baseClient.handleRequest(apiRequest);

      return DataResponse.fromJson(response, (data) => null);
    } catch (e) {
      final res = (e as dynamic).response;
      if (res != null) {
        return DataResponse.fromJson(res?.data, (data) => null);
      }
      return DataResponse(message: e.toString());
    }
  }

  Future<ListResponse<UserModel?>> subscriptionPlanList() async {
    ApiRequest apiRequest = ApiRequest(
      url: ApiConstants.subscriptionPlan,
      requestType: RequestType.get,
    );
    try {
      var response = await _baseClient.handleRequest(apiRequest);

      return ListResponse.fromJson(
        response,
        (data) => UserModel.fromJson(data),
      );
    } catch (e) {
      final res = (e as dynamic).response;
      if (res != null) {
        return ListResponse.fromJson(res?.data, (data) => null);
      }
      return ListResponse(message: e.toString());
    }
  }

  Future<DataResponse<UserModel?>> lawnSizeUpdate(
    final Map<String, dynamic> body,
  ) async {
    ApiRequest apiRequest = ApiRequest(
      url: ApiConstants.lawnSizeUpdate,
      requestType: RequestType.post,
      body: body,
    );
    try {
      var response = await _baseClient.handleRequest(apiRequest);

      return DataResponse.fromJson(
        response,
        (data) => UserModel.fromJson(data),
      );
    } catch (e) {
      final res = (e as dynamic).response;
      if (res != null) {
        return DataResponse.fromJson(res?.data, (data) => null);
      }
      return DataResponse(message: e.toString());
    }
  }

  ///CMS==== ////
  Future<DataResponse<UserModel?>> getCms({required String type}) async {
    ApiRequest apiRequest = ApiRequest(
      url: "${ApiConstants.getCms}?type=$type",
      requestType: RequestType.get,
    );
    try {
      var response = await _baseClient.handleRequest(apiRequest);
      return DataResponse.fromJson(
        response,
        (data) => UserModel.fromJson(data),
      );
    } catch (e) {
      final res = (e as dynamic).response;
      if (res != null) {
        return DataResponse.fromJson(res?.data, (data) => null);
      }
      return DataResponse(message: e.toString());
    }
  }

  Future<ListResponse<PesticideRecommendationModel?>>
  getPesticideRecommendation() async {
    ApiRequest apiRequest = ApiRequest(
      url: ApiConstants.pesticideRecommendation,
      requestType: RequestType.get,
    );
    try {
      var response = await _baseClient.handleRequest(apiRequest);
      return ListResponse.fromJson(
        response,
        (data) => PesticideRecommendationModel.fromJson(data),
      );
    } catch (e) {
      final res = (e as dynamic).response;
      if (res != null) {
        return ListResponse.fromJson(res?.data, (data) => null);
      }
      return ListResponse(message: e.toString());
    }
  }

  Future<ListResponse<PesticideRecommendationModel?>>
  getUserFertilizerList() async {
    ApiRequest apiRequest = ApiRequest(
      url: ApiConstants.fertilizerList,
      requestType: RequestType.get,
    );
    try {
      var response = await _baseClient.handleRequest(apiRequest);
      return ListResponse.fromJson(
        response,
        (data) => PesticideRecommendationModel.fromJson(data),
      );
    } catch (e) {
      final res = (e as dynamic).response;
      if (res != null) {
        return ListResponse.fromJson(res?.data, (data) => null);
      }
      return ListResponse(message: e.toString());
    }
  }

  Future<ListResponse<PesticideRecommendationModel?>>
  calculateFertilizer() async {
    ApiRequest apiRequest = ApiRequest(
      url: ApiConstants.calculateFertilizerList,
      requestType: RequestType.get,
    );
    try {
      var response = await _baseClient.handleRequest(apiRequest);
      return ListResponse.fromJson(
        response,
        (data) => PesticideRecommendationModel.fromJson(data),
      );
    } catch (e) {
      final res = (e as dynamic).response;
      if (res != null) {
        return ListResponse.fromJson(res?.data, (data) => null);
      }
      return ListResponse(message: e.toString());
    }
  }

  Future<ListResponse<PesticideRecommendationModel?>>
  getAllPesticidesList() async {
    ApiRequest apiRequest = ApiRequest(
      url: ApiConstants.pesticideList,
      requestType: RequestType.get,
    );
    try {
      var response = await _baseClient.handleRequest(apiRequest);
      return ListResponse.fromJson(
        response,
        (data) => PesticideRecommendationModel.fromJson(data),
      );
    } catch (e) {
      final res = (e as dynamic).response;
      if (res != null) {
        return ListResponse.fromJson(res?.data, (data) => null);
      }
      return ListResponse(message: e.toString());
    }
  }

  Future<DataResponse<Object?>> resetSuggestionList(id) async {
    Map<String, dynamic> body = {"id": id};
    ApiRequest apiRequest = ApiRequest(
      url: ApiConstants.resetUserList,
      requestType: RequestType.post,
      body: body,
    );
    try {
      var response = await _baseClient.handleRequest(apiRequest);
      return DataResponse.fromJson(response, (data) => data);
    } catch (e) {
      final res = (e as dynamic).response;
      if (res != null) {
        return DataResponse.fromJson(res?.data, (data) => null);
      }
      return DataResponse(message: e.toString());
    }
  }

  Future<DataResponse<PesticidesDiaryModel?>> getAllPesticidesDiary() async {
    ApiRequest apiRequest = ApiRequest(
      url: ApiConstants.diaryRecord,
      requestType: RequestType.get,
    );
    try {
      var response = await _baseClient.handleRequest(apiRequest);
      return DataResponse.fromJson(
        response,
        (data) => PesticidesDiaryModel.fromJson(data),
      );
    } catch (e) {
      final res = (e as dynamic).response;
      if (res != null) {
        return DataResponse.fromJson(res?.data, (data) => null);
      }
      return DataResponse(message: e.toString());
    }
  }

  Future<DataResponse<Object?>> applyToggle(Map<String, dynamic> body) async {
    ApiRequest apiRequest = ApiRequest(
      url: ApiConstants.applyToggle,
      requestType: RequestType.post,
      body: body,
    );
    try {
      var response = await _baseClient.handleRequest(apiRequest);
      return DataResponse.fromJson(
        response,
        (data) => PesticidesDiaryModel.fromJson(data),
      );
    } catch (e) {
      final res = (e as dynamic).response;
      if (res != null) {
        return DataResponse.fromJson(res?.data, (data) => null);
      }
      return DataResponse(message: e.toString());
    }
  }

  Future<DataResponse<UserModel?>> updateDairyNote(
    Map<String, dynamic> body,
  ) async {
    ApiRequest apiRequest = ApiRequest(
      url: ApiConstants.updateDiaryNote,
      requestType: RequestType.post,
      body: body,
    );
    try {
      var response = await _baseClient.handleRequest(apiRequest);
      return DataResponse.fromJson(
        response,
        (data) => UserModel.fromJson(data),
      );
    } catch (e) {
      final res = (e as dynamic).response;
      if (res != null) {
        return DataResponse.fromJson(res?.data, (data) => null);
      }
      return DataResponse(message: e.toString());
    }
  }

  Future<DataResponse<UserModel?>> subscriptionApi(
    Map<String, dynamic> data,
  ) async {
    ApiRequest apiRequest = ApiRequest(
      url: ApiConstants.userSubscription,
      requestType: RequestType.post,
      body: data,
    );
    try {
      var response = await _baseClient.handleRequest(apiRequest);
      return DataResponse.fromJson(
        response,
        (data) => UserModel.fromJson(data),
      );
    } catch (e) {
      final res = (e as dynamic).response;
      if (res != null) {
        return DataResponse.fromJson(res?.data, (data) => null);
      }
      return DataResponse(message: e.toString());
    }
  }

  Future<DataResponse<Object?>> markAllPurchased(
    Map<String, dynamic> data,
  ) async {
    ApiRequest apiRequest = ApiRequest(
      url: ApiConstants.markAllPurchased,
      requestType: RequestType.raw,
      body: data,
    );
    try {
      var response = await _baseClient.handleRequest(apiRequest);
      return DataResponse.fromJson(response, (data) => data);
    } catch (e) {
      final res = (e as dynamic).response;
      if (res != null) {
        return DataResponse.fromJson(res?.data, (data) => null);
      }
      return DataResponse(message: e.toString());
    }
  }

  ///SignUp Performer=====
  Future<DataResponse<UserModel?>> signUpPerformer(
    Map<String, dynamic> body,
  ) async {
    Utils.showLoading();

    ApiRequest apiRequest = ApiRequest(
      url: ApiConstants.signup,
      requestType: RequestType.post,
      body: body,
    );
    try {
      var response = await _baseClient.handleRequest(apiRequest);
      Utils.hideLoading();
      return DataResponse.fromJson(
        response,
        (data) => UserModel.fromJson(data),
      );
    } catch (e, err) {
      debugPrint("erorrrr========>${err}");
      Utils.hideLoading();
      final res = (e as dynamic).response;
      if (res != null) {
        return DataResponse.fromJson(res?.data, (data) => null);
      }
      return DataResponse(message: e.toString());
    }
  }

  Future<DataResponse<UserModel?>> notificationStatus(
    Map<String, dynamic> body,
  ) async {
    Utils.showLoading();

    ApiRequest apiRequest = ApiRequest(
      url: ApiConstants.notificationOnOff,
      requestType: RequestType.post,
      body: body,
    );
    try {
      var response = await _baseClient.handleRequest(apiRequest);
      Utils.hideLoading();
      return DataResponse.fromJson(
        response,
        (data) => UserModel.fromJson(data),
      );
    } catch (e, err) {
      debugPrint("erorrrr========>${err}");
      Utils.hideLoading();
      final res = (e as dynamic).response;
      if (res != null) {
        return DataResponse.fromJson(res?.data, (data) => null);
      }
      return DataResponse(message: e.toString());
    }
  }

  Future<DataResponse<UserModel?>> isRainNotification(
    Map<String, dynamic> body,
  ) async {
    Utils.showLoading();

    ApiRequest apiRequest = ApiRequest(
      url: ApiConstants.notificationOnOffRain,
      requestType: RequestType.post,
      body: body,
    );
    try {
      var response = await _baseClient.handleRequest(apiRequest);
      Utils.hideLoading();
      return DataResponse.fromJson(
        response,
        (data) => UserModel.fromJson(data),
      );
    } catch (e, err) {
      debugPrint("erorrrr========>${err}");
      Utils.hideLoading();
      final res = (e as dynamic).response;
      if (res != null) {
        return DataResponse.fromJson(res?.data, (data) => null);
      }
      return DataResponse(message: e.toString());
    }
  }

  Future<DataResponse<UserModel?>> isWaterNotification(
    Map<String, dynamic> body,
  ) async {
    Utils.showLoading();

    ApiRequest apiRequest = ApiRequest(
      url: ApiConstants.notificationOnOffCron,
      requestType: RequestType.post,
      body: body,
    );
    try {
      var response = await _baseClient.handleRequest(apiRequest);
      Utils.hideLoading();
      return DataResponse.fromJson(
        response,
        (data) => UserModel.fromJson(data),
      );
    } catch (e, err) {
      debugPrint("erorrrr========>${err}");
      Utils.hideLoading();
      final res = (e as dynamic).response;
      if (res != null) {
        return DataResponse.fromJson(res?.data, (data) => null);
      }
      return DataResponse(message: e.toString());
    }
  }

  /// ------------------------- location Update Api ------------------------------------
  Future<DataResponse<UserModel?>> locationUpdateApi(
    final Map<String, dynamic> body,
  ) async {
    ApiRequest apiRequest = ApiRequest(
      url: ApiConstants.locationUpdate,
      requestType: RequestType.post,
      body: body,
    );
    try {
      var response = await _baseClient.handleRequest(apiRequest);

      return DataResponse.fromJson(
        response,
        (data) => UserModel.fromJson(data),
      );
    } catch (e) {
      final res = (e as dynamic).response;
      if (res != null) {
        return DataResponse.fromJson(res?.data, (data) => null);
      }
      return DataResponse(message: e.toString());
    }
  }

  Future<DataResponse<UserModel?>> socialLogin(
    Map<String, dynamic> body,
  ) async {
    Utils.showLoading();

    ApiRequest apiRequest = ApiRequest(
      url: ApiConstants.socialLogin,
      requestType: RequestType.post,
      body: body,
    );
    try {
      var response = await _baseClient.handleRequest(apiRequest);
      Utils.hideLoading();
      return DataResponse.fromJson(
        response,
        (data) => UserModel.fromJson(data),
      );
    } catch (e, err) {
      debugPrint("erorrrr========>${err}");
      Utils.hideLoading();
      final res = (e as dynamic).response;
      if (res != null) {
        return DataResponse.fromJson(res?.data, (data) => null);
      }
      return DataResponse(message: e.toString());
    }
  }

  /// Submit Otp===
  Future<DataResponse<UserModel?>> submitOtp(
    final Map<String, dynamic> body,
  ) async {
    ApiRequest apiRequest = ApiRequest(
      url: ApiConstants.verifyOtp,
      requestType: RequestType.post,
      body: body,
    );
    try {
      var response = await _baseClient.handleRequest(apiRequest);

      return DataResponse.fromJson(
        response,
        (data) => UserModel.fromJson(data),
      );
    } catch (e) {
      final res = (e as dynamic).response;
      if (res != null) {
        return DataResponse.fromJson(res?.data, (data) => null);
      }
      return DataResponse(message: e.toString());
    }
  }

  ///  Resend Otp====///
  Future<DataResponse<UserModel?>> resendOtp(Map<String, dynamic> body) async {
    ApiRequest apiRequest = ApiRequest(
      url: ApiConstants.resendOtp,
      requestType: RequestType.post,
      body: body,
    );
    try {
      var response = await _baseClient.handleRequest(apiRequest);

      return DataResponse.fromJson(
        response,
        (data) => UserModel.fromJson(data),
      );
    } catch (e) {
      final res = (e as dynamic).response;
      if (res != null) {
        return DataResponse.fromJson(res?.data, (data) => null);
      }
      return DataResponse(message: e.toString());
    }
  }

  ///------forgot password--------
  Future<DataResponse<UserModel?>> forgotPasswordApi(
    final Map<String, dynamic> body,
  ) async {
    ApiRequest apiRequest = ApiRequest(
      url: ApiConstants.forgetPassword,
      requestType: RequestType.post,
      body: body,
    );
    try {
      var response = await _baseClient.handleRequest(apiRequest);

      return DataResponse.fromJson(
        response,
        (data) => UserModel.fromJson(data),
      );
    } catch (e) {
      final res = (e as dynamic).response;
      if (res != null) {
        return DataResponse.fromJson(res?.data, (data) => null);
      }
      return DataResponse(message: e.toString());
    }
  }

  ///-------------get event category list-----------------
}

class Files {
  String? name;
  String? path;
  int? type;
  int? id;
  String? thumbnail;
  Uint8List? placeHolder;

  Files({
    this.name,
    this.path,
    this.type,
    this.thumbnail,
    this.placeHolder,
    this.id,
  });

  Files.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    path = json['path'];
    type = json['type'];
    id = json['id'];
    thumbnail = json['thumbnail'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['path'] = this.path;
    data['id'] = this.id;
    data['type'] = this.type;
    data['thumbnail'] = this.thumbnail;
    return data;
  }
}

// class ImageListModel {
//   String? images;
//   String? video;
//   int? type;
//   String? thumbnail;
//   Uint8List? placeHolder;
//
//   ImageListModel(
//       {this.images, this.video, this.thumbnail, this.type, this.placeHolder});
//
//   ImageListModel.fromJson(Map<String, dynamic> json) {
//     images = json['images'];
//     video = json['video'];
//     type = json['type'];
//     placeHolder = json['placeHolder'];
//     thumbnail = json['thumbnail'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['images'] = this.images;
//     data['video'] = this.video;
//     data['type'] = this.type;
//     data['placeHolder'] = this.placeHolder;
//     data['thumbnail'] = this.thumbnail;
//     return data;
//   }
// }
