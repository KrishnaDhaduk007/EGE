import 'package:ege_main_app/apiservice/api_client.dart';
import 'package:ege_main_app/apiservice/api_const.dart';
import 'package:ege_main_app/apiservice/api_listener.dart';
import 'package:ege_main_app/apiservice/api_params.dart';
import 'package:ege_main_app/model/user_location_model.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:get/get.dart';

class LocationController extends GetxController {
  RxBool sendUserLocationLoading = false.obs;
  RxBool getUserLocationsLoading = false.obs;
  RxList<UserLocation> userLocations = <UserLocation>[].obs;

  /// Send user location to server
  sendUserLocation(double latitude, double longitude) {
    sendUserLocationLoading(true);

    Map<String, dynamic> body = {
      ApiParams.latitude: latitude,
      ApiParams.longitude: longitude,
    };

    ApiClient().postRequest(
      url: ApiConstant.userLocationUrl,
      body: body,
      listener: CommonApiResponseListener(
        onSuccessCallback: (data) {
          print("Send Location Success: $data");
          Constant().showCommonSnackBar(message: "${(data as Map)['message']}");
          sendUserLocationLoading(false);
        },
        onErrorCallback: (message, statusCode) {
          print("Send Location Error: $statusCode, $message");
          Constant().showCommonSnackBar(message: message,isError: true);
          sendUserLocationLoading(false);
        },
      ),
    );
  }

  /// Get user locations from server
  getUserLocations() {
    getUserLocationsLoading(true);
    userLocations.clear();

    ApiClient().getRequest(
      url: ApiConstant.userLocationUrl,
      listener: CommonApiResponseListener(
        onSuccessCallback: (data) {
          print("Get User Locations Success: $data");

          UserLocationsResponse response = UserLocationsResponse.fromJson(data as Map<String, dynamic>);
          userLocations.value = response.userLocations;
          getUserLocationsLoading(false);
        },
        onErrorCallback: (message, statusCode) {
          print("Get User Locations Error: $statusCode, $message");
          Constant().showCommonSnackBar(message: message, isError: true);

          getUserLocationsLoading(false);
        },
      ),
    );
  }
}