import 'package:ege_main_app/customer/models/onboarding_model.dart';
import 'package:ege_main_app/utils/images.dart';
import 'package:get/get.dart';

class OnboardingController extends GetxController {
  var currentPage = 0.obs;

  final onboardingPages = <OnboardingModel>[
    OnboardingModel(
      image: ImagePath.onboarding1,
      title: 'One best app for all your needs',
      description: 'Easy shopping for all your needs just in hand, trusted by millions of people in the world.',
    ),
    OnboardingModel(
      image: ImagePath.onboarding2,
      title: 'Get real-time updates for all deliveries',
      description: 'Easy shopping for all your needs just in hand, trusted by millions of people in the world.',
    ),
    OnboardingModel(
      image: ImagePath.onboarding3,
      title: 'We care about plant and for environment',
      description: 'Easy shopping for all your needs just in hand, trusted by millions of people in the world.',
    ),
  ].obs;

  // Called on page change
  void changePage(int index) => currentPage.value = index;
}
