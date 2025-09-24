import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../utils/constant.dart';
import 'package:ege_main_app/apiservice/api_client.dart';
import 'package:ege_main_app/apiservice/api_const.dart';
import 'package:ege_main_app/apiservice/api_listener.dart';

class TellUsAboutYourSelfController extends GetxController {
  late TabController tabController;
  int currentStep = 0;

  // Step 1 data
  String selectedSelling = "I'm not selling products yet";
  List<String> selectedSources = [];
  String selectedRevenue = '\$100 - \$1,000';
  String selectedIndustry = 'Trading';

  // Step 2 data
  String selectedCountry = 'United States';
  // TextEditingController firstNameController = TextEditingController(text: 'EGE');
  // TextEditingController lastNameController = TextEditingController(text: 'Admin');
  // TextEditingController addressController = TextEditingController(text: '6258 Washington Ave, Manchester, Kentucky 39495');
  // TextEditingController cityController = TextEditingController(text: 'Washington');
  TextEditingController firstNameController = TextEditingController();
  TextEditingController lastNameController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  TextEditingController cityController = TextEditingController();
  TextEditingController numberController = TextEditingController();
  String selectedProvince = '';
  String selectedPostalCode = '';

  void handleFinalSubmit() {

    if (kDebugMode) {
      print('=== Step 1 Data ===');
      print('Selling Status: $selectedSelling');
      print('Sources: $selectedSources');
      print('Revenue: $selectedRevenue');
      print('Industry: $selectedIndustry');

      print('=== Step 2 Data ===');
      print('Country: $selectedCountry');
      print('First Name: ${firstNameController.text}');
      print('Last Name: ${lastNameController.text}');
      print('Address: ${addressController.text}');
      print('City: ${cityController.text}');
      print('Province: $selectedProvince');
      print('Postal Code: $selectedPostalCode');

    }

  }

  final List<String> sellingOptions = ["I'm not selling products yet", "Just getting started", "Selling for 1-6 months", "Selling for 6+ months"];

  final List<String> sourceOptions = ['Instagram', 'Facebook', 'Personal Website', 'Others'];

  final List<String> revenueOptions = ['\$0 - \$100', '\$100 - \$1,000', '\$1,000 - \$5,000', '\$5,000 - \$10,000', '\$10,000+'];

  final List<String> industryOptions = ['Trading', 'Agriculture', 'Livestock', 'Organic Farming', 'Dairy', 'Others'];

  final List<String> countries = ['United States', 'Canada', 'United Kingdom', 'Australia', 'India', 'Others'];

  final List<String> provinces = ['Please choose one', 'California', 'Texas', 'New York', 'Florida', 'Kentucky'];

  final List<String> postalCodes = ['Please choose one', '10001', '90210', '33101', '39495'];

  var isOnboardingStep1 = false.obs;
  var isOnboardingStep2 = false.obs;


  /// N. 04/07
  void submitOnboardingStep1(BuildContext context, VoidCallback onSuccessNextStep) {
    isOnboardingStep1(true);

    ApiClient().postRequest(
      url: ApiConstant.fOnboardingStep1,
      body: {
        "sellingStatus": selectedSelling,
        "heardFrom": selectedSources,
        "incomeRange": selectedRevenue,
        "industry": selectedIndustry,
      },
      listener: CommonApiResponseListener(
        onErrorCallback: (error, code) {
          isOnboardingStep1(false);
          print("Step 1 API Error: $error");
          Constant().showCommonSnackBar(message: error);
        },
        onSuccessCallback: (data) {
          isOnboardingStep1(false);
          print("Step 1 API Success: $data");

          String message = "";
          if (data is Map && data['message'] != null) {
            message = data['message'];
          } else {
            message = "Step 1 submitted successfully";
          }
          Constant().showCommonSnackBar(message: message);

          onSuccessNextStep();
        },
      ),
    );
  }

  void submitOnboardingStep2(BuildContext context, VoidCallback onSuccessNextStep) {
    isOnboardingStep2(true);

    ApiClient().postRequest(
      url: "${ApiConstant.baseUrl}profile/onboarding-step-2",
      body: {
        "country": selectedCountry,
        "firstName": firstNameController.text.trim(),
        "lastName": lastNameController.text.trim(),
        "addresses": [
          {
            "country": selectedCountry,
            "address": addressController.text.trim(),
            "city": cityController.text.trim(),
            "province": selectedProvince,
            "postalCode": selectedPostalCode,
          }
        ],
        "city": cityController.text.trim(),
        "province": selectedProvince,
        "postalCode": selectedPostalCode,
      },
      listener: CommonApiResponseListener(
        onErrorCallback: (error, code) {
          isOnboardingStep2(false);

          print("Step 2 API Error: $error");
          Constant().showCommonSnackBar(message: error);
        },
        onSuccessCallback: (data) {
          isOnboardingStep2(false);

          print("Step 2 API Success: $data");

          String message = "";
          if (data is Map && data['message'] != null) {
            message = data['message'];
          } else {
            message = "Step 2 submitted successfully";
          }

          Constant().showCommonSnackBar(message: message);

          onSuccessNextStep();
        },
      ),
    );
  }


// void submitOnboardingStep1(BuildContext context, VoidCallback onSuccessNextStep) {
  //   ApiClient().postRequest(
  //     url: "${ApiConstant.baseUrl}profile/onboarding-step-1",
  //     body: {
  //       "sellingStatus": selectedSelling,
  //       "heardFrom": selectedSources,
  //       "incomeRange": selectedRevenue,
  //       "industry": selectedIndustry,
  //     },
  //     listener: CommonApiResponseListener(
  //       onErrorCallback: (error, code) {
  //         print("Step 1 API Error: $error");
  //         // ScaffoldMessenger.of(context).showSnackBar(
  //         //   SnackBar(content: Text("Failed to submit step 1: $error")),
  //         // );
  //
  //         Constant().showCommonSnackBar(message: error);
  //       },
  //       onSuccessCallback: (data) {
  //         print("Step 1 API Success: $data");
  //         ScaffoldMessenger.of(context).showSnackBar(
  //           const SnackBar(content: Text("Step 1 submitted successfully")),
  //         );
  //
  //         Constant().showCommonSnackBar(message: error);
  //
  //         onSuccessNextStep();
  //       },
  //     ),
  //   );
  // }
}
