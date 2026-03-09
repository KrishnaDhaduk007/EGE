class ApiConstant {

  /// Base Url :-
  // static const String baseUrl = "https://ege-platform.onrender.com/api/";
  // static const String baseUrl = "https://ege-be-l758.onrender.com/api/";
  static const String baseUrl = "https://ege-be.onrender.com/api/";

  /// Google Places API Key :-
  static const String googlePlacesApiKey = "AIzaSyBTcQjIVmyk841A7L1irT50FWaNyBWdBQw";

  /// Image Path :-
  // static const String imageUrlPath = "https://ege-platform.onrender.com/uploads/";
  static const String imageUrlPath = "https://ege-be-l758.onrender.com/uploads/";

  /// Privacy Policy :-
  // static const String privacyUrl = "https://www.egeorganic.com/privacy";
  // static const String privacyUrl = "https://ege-be-l758.onrender.com/api/privacy";
  static const String privacyUrl = "${baseUrl}privacy";

  /// Terms of Service :-
  // static const String termsOfServiceUrl = "https://www.egeorganic.com/terms";
  static const String termsOfServiceUrl = "https://ege-be-l758.onrender.com/api/terms";

  /// About :-
  // static const String aboutUrl = "https://www.egeorganic.com/about";
  static const String aboutUrl = "https://ege-be-l758.onrender.com/api/about";

  /// Auth Section :-
  static const String login = "${baseUrl}auth/login";
  static const String fSignUpUrl = "${baseUrl}auth/register";
  static const String fVerifyOtp = "${baseUrl}auth/verify-otp";
  static const String fResendOtp = "${baseUrl}auth/resend-otp";
  static const String fForgotPassword = "${baseUrl}auth/forgot-password";
  static const String loginUrl = "${baseUrl}admin_login";

  /// Onboarding Step :-
  static const String fOnboardingStep1 = "${ApiConstant.baseUrl}profile/onboarding-step-1";
  static const String fOnboardingStep2 = "${ApiConstant.baseUrl}profile/onboarding-step-2";

  static const String categoryUrl = "${baseUrl}categories";
  static const String productsUrl = "${baseUrl}products";

  ///  Profile Section :-
  static const String profile = "${ApiConstant.baseUrl}profile";
  static const String updateProfile = "${ApiConstant.baseUrl}profile/update-profile";
  static const String uploadProfileImage = "${ApiConstant.baseUrl}profile/upload-profile-image";
  static const String getAddresses = "${ApiConstant.baseUrl}profile/addresses";
  static const String addAddress = "${ApiConstant.baseUrl}profile/add-address";
  static String updateAddress(String addressId) => "${ApiConstant.baseUrl}profile/update-address/$addressId";
  static String deleteAddress(String addressId) => "${ApiConstant.baseUrl}profile/delete-address/$addressId";

  static const String uploadGovernmentIdUrl = "${ApiConstant.baseUrl}profile/upload-government-id";
  static const String fDashboardUrl = "${baseUrl}dashboard";
  static const String cartUrl = "${baseUrl}cart";
  static const String wishlistUrl = "${baseUrl}wishlist";
  static String removeFromWishlist(String productId) => "${baseUrl}wishlist/$productId";
  static const String clearWishlist = "${baseUrl}cart/clear";

  static const String farmerAccountUrl = "${baseUrl}farmer-account";
  static const String farmerGeneralSetting = "${baseUrl}general-setting";
  static const String farmerTaxesDutiesUrl = '${baseUrl}farmer-account/taxes-duties';
  static const String withdrawalUrl = "${baseUrl}withdrawal";

  static const String ratingUrl = "$baseUrl/rating";
  static const userLocationUrl = "$baseUrl/user-location";

  static const String helpSectionUrl = "${baseUrl}help-section";
  static const String logOutUrl = "${baseUrl}auth/logout";
  static const String notificationSettingsUrl = "${baseUrl}notification-settings";

  static const String resetPasswordUrl = "${baseUrl}auth/reset-password";
  static const String setProfileRatingUrl = "${baseUrl}profile/set-profile-rating";

  static const String notificationsUrl = "${baseUrl}notifications";

  static const String referralsUrl = "${baseUrl}farmer-account/referrals/total-earnings";
  static const String addBankUrl = "${baseUrl}delivery-partner/bank-account";
  static const String dailyDeliveryCapacityUrl = "${baseUrl}delivery-partner/daily-delivery-capacity";
  static const String deliveryStatisticsUrl = "${baseUrl}orders/delivery-partner/statistics";
  static const String deliveryEarningsUrl = "${baseUrl}orders/delivery-partner/earnings";
  static const String farmerProductsUrl = "${baseUrl}products/farmer/products";
  static const String ordersUrl = "${baseUrl}orders";
  static const String ordersPaymentUrl = "${baseUrl}payments/checkout";
  static const String paymentVerifyUrl = "${baseUrl}payments/verify";
  static const String deliveryZoneUrl = "${baseUrl}delivery-partner/delivery-zone";
  static const String deliveryPartnerAvailabilityUrl = "${baseUrl}orders/delivery-partner/availability";
  static const String farmerOrderStatsUrl = "${baseUrl}orders/farmer/order-stats";
  static const String deliveryPartnerOrdersUrl = "${baseUrl}orders/delivery-partner/orders";
  static const String vehicleRegisterUrl = "${baseUrl}vehicle/partner/register";
  static const String getVehiclePartnerUrl = "${baseUrl}vehicle/partner";
  static const String adminOrdersUrl = "$ordersUrl/farmer/admin-orders";

  static String orderReviewUrl(String orderId) {
    return "${baseUrl}orders/$orderId/review";
  }

  static String getLiveTrackingUrl(String orderId) {
    return "${baseUrl}orders/$orderId/live-tracking-data";
  }

  static String orderTrackingUrl(String orderId) {
    return "${baseUrl}orders/$orderId/tracking";
  }

  static String invoiceUrl(String orderId) {
    return "${baseUrl}orders/$orderId/invoice";
  }

  static String getOrderByIdUrl(String orderId) {
    return "${baseUrl}orders/$orderId";
  }
  static const String referralShareUrls = "${baseUrl}referral/share-urls";
  static const String referralInfoUrl = "${baseUrl}referral/info";
  static const String referralRequestPayoutUrl = "${baseUrl}referral/request-payout";
  static const String addReferrerUrl = "${baseUrl}referral/add-referrer";

  static String addNotifyUrl(String orderId) {
    return "${baseUrl}farmer-responses/request/$orderId";
  }

  static String productNotifyUrl(String productId) {
    return "${baseUrl}products/$productId/notify";
  }

  static const String fProductEditRequestsUrl = "${baseUrl}farmer-product-edit-requests";

  /// Delivery History
  static const String deliveryHistoryUrl = "${baseUrl}orders/get-history";

  /// CO2 Review
  static const String co2ReviewUrl = "${baseUrl}co2review";
  static String getCO2ReviewsByProductUrl(String productId, [String? type]) => type != null ? "${baseUrl}co2review/product/$productId?type=$type" : "${baseUrl}co2review/product/$productId";
  static String deleteCO2ReviewUrl(String reviewId) => "${baseUrl}co2review/$reviewId";
  static String updateCO2ReviewUrl(String reviewId) => "${baseUrl}co2review/$reviewId";

  /// Subscription Plans
  static const String subscriptionPlansUrl = "${baseUrl}subscriptions/plans/all";
  static const String couponsUrl = "${baseUrl}coupons/available";
  static const String couponsCountUrl = "${baseUrl}coupons/available/count";
  static const String couponsValidateUrl = "${baseUrl}coupons/validate";
  static String subscribePlanUrl(String planId) => "${baseUrl}subscriptions/subscribe/$planId";
  static const String subscribeCustomUrl = "${baseUrl}subscriptions/subscribe/custom";
  static const String mySubscriptionsUrl = "${baseUrl}subscriptions/my-subscriptions";
  static String subscriptionByIdUrl(String subscriptionId) => "${baseUrl}subscriptions/my-subscriptions/$subscriptionId";
  static String updateSubscriptionDatesUrl(String subscriptionId) => "${baseUrl}subscriptions/my-subscriptions/$subscriptionId/dates";
  static String pauseSubscriptionUrl(String subscriptionId) => "${baseUrl}subscriptions/my-subscriptions/$subscriptionId/pause";
  static String cancelSubscriptionUrl(String subscriptionId) => "${baseUrl}subscriptions/my-subscriptions/$subscriptionId/cancel";

  /// Recent Searches
  static const String recentSearches = "${baseUrl}products/recent-searches";
  static String deleteRecentSearch(String searchId) => "${baseUrl}products/recent-searches/$searchId";
  static const String deleteAllRecentSearches = "${baseUrl}products/recent-searches";

  /// Banners
  static const String banners = "${baseUrl}banners";

  /// Restock Requests
  static const String restockRequestsUrl = "${baseUrl}restock-request";

  /// Payment History
  static const String paymentHistoryUrl = "${baseUrl}payments/history";

  /// CO2 Summary
  static const String co2SummaryUrl = "${baseUrl}co2/summary";
}
