import 'package:ege_main_app/customer/models/onboarding_model.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/images.dart';
import 'package:get/get.dart';

class OnboardingController extends GetxController {
  var currentPage = 0.obs;

  final onboardingPages = <OnboardingModel>[
    OnboardingModel(
      image: ImagePath.onboarding1,
      title: AppTexts.oneBestAppForAllYourNeeds,
      description: AppTexts.easyShoppingForAllYourNeeds,
    ),
    OnboardingModel(
      image: ImagePath.onboarding2,
      title: AppTexts.getRealTimeUpdatesForAllDeliveries,
      description: AppTexts.easyShoppingForAllYourNeeds,
    ),
    OnboardingModel(
      image: ImagePath.onboarding3,
      title: AppTexts.weCareAboutPlantAndForEnvironment,
      description: AppTexts.easyShoppingForAllYourNeeds,
    ),
  ].obs;

  void changePage(int index) => currentPage.value = index;
}
