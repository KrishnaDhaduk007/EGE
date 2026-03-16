import 'dart:async';
import 'package:ege_main_app/api_service/api_params.dart';
import 'package:ege_main_app/customer/controller/cart/cart_controller.dart';
import 'package:ege_main_app/customer/controller/home/home_controller.dart';
import 'package:ege_main_app/customer/controller/profile/profile_controller.dart';
import 'package:ege_main_app/customer/controller/speech/speech_controller.dart';
import 'package:ege_main_app/customer/controller/products_detail/products_detail_controller.dart';
import 'package:ege_main_app/customer/controller/subscription/subscription_controller.dart';
import 'package:ege_main_app/customer/controller/wishlist/wishlist_controller.dart';
import 'package:ege_main_app/customer/mobile/screens/cart%20_checklist/customer_mobile_cart_checklist_screen.dart';
import 'package:ege_main_app/customer/mobile/screens/home/reward_voucher_card.dart';
import 'package:ege_main_app/customer/mobile/screens/order_waiting_payment/my_order_screen.dart';
import 'package:ege_main_app/customer/mobile/screens/profile/customer_profile_screen.dart';
import 'package:ege_main_app/customer/mobile/screens/settings/address/address_screen.dart';
import 'package:ege_main_app/customer/mobile/screens/settings/notification/notification_screen.dart';
import 'package:ege_main_app/customer/mobile/screens/subscription/customer_mobile_subscription_screen.dart';
import 'package:ege_main_app/customer/web_updated/c_web_widget/c-web_produc_recommendations.dart';
import 'package:ege_main_app/customer/web_updated/c_web_widget/c_subscription_pack_section.dart';
import 'package:ege_main_app/customer/web_updated/c_web_widget/c_web_banner_ctegories.dart';
import 'package:ege_main_app/customer/web_updated/c_web_widget/c_web_category_circles.dart';
import 'package:ege_main_app/customer/web_updated/c_web_widget/c_web_trending_now_section.dart';
import 'package:ege_main_app/customer/web_updated/controller/home/c_web_home_controller.dart';
import 'package:ege_main_app/customer/widgets/best_sellers_widget.dart';
import 'package:ege_main_app/customer/widgets/common_banner_card_card.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/farmer/background_container_screen.dart';
import 'package:ege_main_app/farmer/controller/notification/farmer_notification_controller.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/utils/images.dart';
import 'package:ege_main_app/widgets/common_loader/common_loader.dart';
import 'package:shimmer/shimmer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:get/get.dart';

import '../../../../utils/storage.dart';
import '../../../widgets/c_common_bottom_nav.dart';
import '../checkout/checkout_success_screen.dart';
import '../order_waiting_payment/customer_mobile_live_tracking_screen.dart';
import '../subscription/subscription_list_screen.dart';

class CustomerMobileHomeScreen extends StatefulWidget {
  const CustomerMobileHomeScreen({super.key});

  @override
  State<CustomerMobileHomeScreen> createState() => _CustomerMobileHomeScreenState();
}

class _CustomerMobileHomeScreenState extends State<CustomerMobileHomeScreen> {
  final CWebHomeController cWebHomeController = Get.put(CWebHomeController());
  final SubscriptionController cSubscriptionController = Get.put(SubscriptionController());
  final HomeController homeController = Get.put(HomeController());
  final CartController cartController = Get.put(CartController());
  final WishListController wishlistController = Get.put(WishListController());
  final SpeechController speechController = Get.put(SpeechController());
  final NotificationController notificationController = Get.put(NotificationController());
  final ProductsDetailController productsDetailController = Get.put(ProductsDetailController());
  final ProfileController profileController = Get.put(ProfileController());

  // @override
  // void initState() {
  //   super.initState();
  //   final storedToken = GetStorageData().getStorage(GetStorageData.authToken);
  //   if(storedToken == null){
  //     Get.offAll(CustomerMainScreen());
  //   }
  //   cartController.getCartData();
  //   try {
  //     profileController = Get.find<ProfileController>();
  //   } catch (e) {
  //     profileController = Get.put(ProfileController(), permanent: true);
  //   }
  //
  //   WidgetsBinding.instance.addPostFrameCallback((_) {
  //     if (profileController.profileData.value == null) {
  //       profileController.getProfileData();
  //     }
  //   });
  //
  //   ever(profileController.profileData, (profile) {
  //     if (profile != null) {
  //       final isBusiness = profile.customerType == ApiParams.b2b;
  //       homeController.rxValue.value = isBusiness;
  //     }
  //   });
  //
  //   initData();
  //   // homeController.initData();
  //   homeController.updateTime();
  //   homeController.timer = Timer.periodic(const Duration(seconds: 1), (timer) => homeController.updateTime());
  //
  //   speechController.setCallbacks(
  //     onFinalResult: (result) {
  //       homeController.searchController.text = result;
  //       homeController.onSearchChanged(result);
  //     },
  //   );
  // }

  @override
  void initState() {
    super.initState();


    WidgetsBinding.instance.addPostFrameCallback((_) {
      final storedToken = GetStorageData().getStorage(GetStorageData.authToken);
      if(storedToken == null){
        Get.offAll(CustomerMainScreen());
      }
      cartController.getCartData();
      // try {
      //   profileController = Get.find<ProfileController>();
      // } catch (e) {
      //   profileController = Get.put(ProfileController(), permanent: true);
      // }

      if (profileController.profileData.value == null) {
        profileController.getProfileData();
      }

      ever(profileController.profileData, (profile) {
        if (profile != null) {
          final isBusiness = profile.customerType == ApiParams.b2b;
          homeController.rxValue.value = isBusiness;
        }
      });

      initData();
      homeController.updateTime();
      homeController.timer = Timer.periodic(const Duration(seconds: 1), (timer) => homeController.updateTime());

      speechController.setCallbacks(
        onFinalResult: (result) {
          homeController.searchController.text = result;
          homeController.onSearchChanged(result);
        },
      );
    });
  }

  initData(){
    homeController.initData();
    profileController.getProfileData();
  }

  @override
  void dispose() {
    homeController.timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      body: BackgroundContainer(
        child: RefreshIndicator(
          onRefresh: () async {
            initData();
          },
          child: SingleChildScrollView(
            child: SafeArea(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Spacing.height(10),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingMedium.h),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      InkWell(
                        onTap: () {
                          Get.to(() => CustomerProfileScreen());
                        },
                        child: Obx(() {
                          if (profileController.isProfileLoading.value) {
                            return CircleAvatar(
                              radius: 20.r,
                              backgroundColor: AppColors.textFiledColor,
                              child: CommonLoader(),
                            );
                          }

                          final profileImage = profileController.profileImageUrl.value;

                          return CircleAvatar(
                            radius: 20.r,
                            backgroundColor: AppColors.textFiledColor,
                            backgroundImage: profileImage.isNotEmpty ? NetworkImage(profileImage) : null,
                            child: profileImage.isEmpty ? getSvgImage(ImagePath.userLogoSvg, color: AppColors.backGroundColor) : null,
                          );
                        }),
                      ),
                      Spacing.width(8),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Obx(() {
                              final profile = profileController.profileData.value;
                              final fName = profile?.firstName ?? '';
                              final lName = profile?.lastName ?? '';
                              final firstName = fName.isNotEmpty ? fName[0].toUpperCase() + fName.substring(1).toLowerCase() : '';
                              final lastName = lName.isNotEmpty ? lName[0].toUpperCase() + lName.substring(1).toLowerCase() : '';

                              final displayName = firstName.isNotEmpty && lastName.isNotEmpty
                                  ? '$firstName $lastName'
                                  : firstName.isNotEmpty ? firstName : AppTexts.user;

                              return CommonText(
                                text: "Hi, $displayName",
                                fontSize: AppDimensions.fontMedium,
                                fontWeight: AppFontWeights.bold,
                                color: AppColors.backGroundColor,
                              );
                            }),
                            FutureBuilder<String>(
                              future: Constant().getCurrentLocationAddress(),
                              builder: (context, snapshot) {
                                String userAddress = '';

                                if (snapshot.connectionState == ConnectionState.waiting) {
                                  return CommonLoader(color: AppColors.backGroundColor,size: 15.h,strokeWidth: 1.5.w);
                                } else if (snapshot.hasData && snapshot.data!.isNotEmpty) {
                                  userAddress = snapshot.data!;
                                }

                                return Obx(() {
                                  final isExpanded = profileController.isAddressExpanded.value;

                                  return InkWell(
                                    onTap: () {
                                      profileController.isAddressExpanded.toggle();
                                    },
                                    child: Row(
                                      crossAxisAlignment: CrossAxisAlignment.center,
                                      children: [
                                        Icon(Icons.location_on, color: AppColors.backGroundColor, size: 18.sp),
                                        Spacing.width(4),
                                        Expanded(
                                          child: CommonText(
                                            text: userAddress,
                                            fontSize: AppDimensions.fontSmall - 2.sp,
                                            fontWeight: AppFontWeights.medium,
                                            color: AppColors.backGroundColor,
                                            maxLines: isExpanded ? 3 : 1,
                                            overflow: isExpanded ? TextOverflow.visible : TextOverflow.ellipsis,
                                          ),
                                        ),
                                        Icon(
                                          isExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down_outlined,
                                          color: AppColors.backGroundColor,
                                          size: 22.sp,
                                        ),
                                      ],
                                    ),
                                  );
                                });
                              },
                            ),
                          ],
                        ),
                      ),
                      Spacing.width(8),
                      Row(
                        children: [
                          InkWell(
                            onTap: () {
                              Get.to(() => CartChecklistScreen());
                            },
                            child: Stack(
                              clipBehavior: Clip.none,
                              children: [
                                CircleAvatar(
                                  radius: 16.r,
                                  backgroundColor: AppColors.backGroundColor,
                                  child: getSvgImage(ImagePath.bagImageSvg, color: AppColors.buttonColor, height: 20),
                                ),
                                Positioned(
                                  top: -8.h,
                                  right: -4.h,
                                  child: Obx(() {
                                    final count = cartController.getCartList.length;
                                    if (count == 0) return SizedBox.shrink();
                                    return Container(
                                      padding: EdgeInsets.all(4.r),
                                      constraints: BoxConstraints(minWidth: 15.w, minHeight: 15.h),
                                      decoration: BoxDecoration(color: AppColors.alertRed, shape: BoxShape.circle, border: Border.all(color: AppColors.backGroundColor, width: 1.3.w)),
                                      alignment: Alignment.center,
                                      child: Text(
                                        '$count',
                                        style: TextStyle(
                                          color: AppColors.backGroundColor,
                                          fontSize: AppDimensions.fontSmall - 2.sp,
                                          fontWeight: AppFontWeights.bold,
                                        ),
                                      ),
                                    );
                                  }),
                                ),
                              ],
                            ),
                          ),
                          Spacing.width(8),
                          InkWell(onTap: () {
                            Get.to(() => CustomerAddressScreen());
                            // Get.to(() => NotificationScreen());
                            // Get.to(() => MyOrderScreen());
                          },
                              child: Stack(
                                clipBehavior: Clip.none,
                                children: [
                                  CircleAvatar(radius: 16.r, backgroundColor: AppColors.backGroundColor, child: getSvgImage(ImagePath.notificationSvg, color: AppColors.buttonColor, height: 20)),
                                  Positioned(
                                    top: -6,
                                    right: -4,
                                    child: Obx(() {
                                      final count = notificationController.unreadCount.value;
                                      if (count == 0) return SizedBox.shrink();
                                      return Container(
                                        padding: EdgeInsets.all(4.r),
                                        constraints: BoxConstraints(minWidth: 15.w, minHeight: 15.h),
                                        decoration: BoxDecoration(color: AppColors.alertRed, shape: BoxShape.circle, border: Border.all(color: AppColors.backGroundColor, width: 1.2.w)),
                                        alignment: Alignment.center,
                                        child: Text(
                                          '$count',
                                          style: TextStyle(
                                            color: AppColors.backGroundColor,
                                            fontSize: AppDimensions.fontSmall - 4.sp,
                                            fontWeight: AppFontWeights.bold,
                                          ),
                                        ),
                                      );
                                    }),
                                  ),
                                ],
                              )),
                        ],
                      )
                    ],
                  ),
                ),
                Spacing.height(14),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingMedium.h),
                  child: CommonButton(
                      width: double.infinity,
                      text: AppTexts.switchToBusiness,
                      rightIcon: Padding(
                        padding: EdgeInsets.only(left: 90.w),
                        child: Obx(() {
                          return FlutterSwitch(
                            value: homeController.rxValue.value,
                            onToggle: (value) {
                                  homeController.rxValue.value = value;
                                  _updateCustomerType(value);
                                },
                                activeColor: AppColors.successActionGreen,
                                inactiveColor: AppColors.lightGray,
                                toggleColor: AppColors.backGroundColor,
                                width: 46.0.w,
                                height: 26.0.h,
                                toggleSize: 24.0,
                                borderRadius: 30.0,
                                padding: 2.0,
                                showOnOff: false,
                              );
                            }),
                      ),
                      onPressed: () {}),
                ),
                Spacing.height(14),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingMedium.h),
                  child: Container(
                    padding: EdgeInsets.all(5.r),
                    decoration: BoxDecoration(
                      color: AppColors.backGroundColor,
                      border: Border.all(color: AppColors.lightGray),
                      borderRadius: BorderRadius.circular(30.r),
                    ),
                    child: TextField(
                      controller: homeController.searchController,
                      focusNode: homeController.searchFocusNode,
                      decoration: InputDecoration(
                        hintText: AppTexts.search,
                        hintStyle: TextStyle(
                          color: Colors.grey[500],
                          fontSize: 16,
                        ),
                        prefixIcon: Icon(
                          Icons.search,
                          color: Colors.grey[600],
                        ),
                        suffixIcon: Obx(() => IconButton(
                          icon: Icon(
                            speechController.isListening.value ? Icons.mic : Icons.mic,
                            color: speechController.isListening.value ? AppColors.pinkMagenta : AppColors.buttonColor,
                            size: 22.sp,
                          ),
                          onPressed: () => speechController.startVoiceSearch(),
                        )),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 16.w,
                          vertical: 12.h,
                        ),
                      ),
                      onChanged: (value) => homeController.onSearchChanged(value),
                      textInputAction: TextInputAction.search,
                    ),
                  ),
                ),
                Spacing.height(11),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingMedium.h),
                  child: CustomerRewardVoucherCard(),
                ),
                Spacing.height(24),
                Obx(() {
                  if(homeController.productBannersList.isEmpty){
                    return SizedBox.shrink();
                  }
                  return Padding(
                    padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingMedium.h),
                    child: bannerCard(context, homeController.middleBannerController),
                  );
                },),

                // Spacing.height(18),
                Padding(
                  padding: EdgeInsets.only(left: AppDimensions.paddingMedium.w),
                  child: CategoryCircles(),
                ),
                Spacing.height(12),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingMedium.h),
                  child: Obx(() => BestSellersWidget(
                        bestSellersList: homeController.bestSellersList,
                        isLoading: homeController.isBestSellersLoading.value,
                        showAll: homeController.showAllBestSellers.value,
                        searchQuery: homeController.searchQuery.value,
                        onTapSeeAll: () {
                          homeController.showAllBestSellers.value = !homeController.showAllBestSellers.value;
                        },
                      )),
                ),
                Spacing.height(22),
                Obx(() {
                    final profile = profileController.profileData.value;
                    final customerType = profile?.customerType ?? ApiParams.b2b;
                    final flashSaleProductData = homeController.flashSaleList.map((p) => {
                              'id': p.id ?? '',
                              'name': p.name ?? '',
                              'image': (p.images != null && p.images!.isNotEmpty) ? p.images!.first : '',
                              'weight': p.weight ?? '0 kg',
                              'price': (p.pricePerKg != null && p.pricePerKg != 0)
                               ? '₹${Constant.calculatePriceByCustomerType(
                                  customerType: customerType,pricePerKg: p.pricePerKg!, retailMarkupPercent: p.retailMarkupPercent ?? 0,).toStringAsFixed(2)}'
                                   : '₹0.00',
                              'mrp': p.mrp ?? '00',
                              'discount': p.offer ?? '00',
                              'offer': p.offer ?? '00',
                              'rating': p.averageRating?.toString() ?? '0.0',
                              'isLiked': p.isLiked?.toString() ?? 'false',
                              'notify': p.notify?.toString() ?? 'false'
                            })
                        .toList();

                    if (homeController.isFlashSaleLoading.value) {
                      return CommonLoader();
                    }

                    if (flashSaleProductData.isEmpty) {
                      return const SizedBox.shrink();
                    }

                    return TrendingNowSection(
                      cartController: cartController,
                      wishlistController: wishlistController,
                      titleText: AppTexts.flashSale,
                      isDurationWidget: false,
                      isGradient: true,isShowAddToBag: true,
                      isAddToBagLoading: cartController.isAddToCartLoading.value,
                      isNotifyMeLoading: productsDetailController.isNotifyLoading.value,
                      productsDetailController: productsDetailController,
                      showAll: homeController.showAllFlashSale.value,
                      searchQuery: homeController.searchQuery.value,
                      productsOverride: flashSaleProductData,
                      onAddToBag: (product) {
                        if(product['notify'] == "true") {
                          productsDetailController.customerNotifyMe(productId: product['id']);
                        } else {
                          if (product['id'] != null && product['id'].toString().isNotEmpty) {
                            cartController.postCartData(productId: (product['id'] ?? ""));
                          }
                        }
                      },
                      onFavorite: (product) {
                        if (product['id'] != null && product['id'].toString().isNotEmpty) {
                          final productId = product['id']!;
                          if(product['isLiked'] == 'false') {
                            wishlistController.addToWishlist(productId, onSuccess: (wishlistItemId) {
                              homeController.getFlashSale();
                            });
                          } else {
                            wishlistController.removeFromWishList(productId: productId ?? '');
                            homeController.getFlashSale();
                          }
                        }
                      },
                      onSeeAll: () {
                        homeController.showAllFlashSale.value = !homeController.showAllFlashSale.value;
                      },
                    ).paddingOnly(bottom: 18.h);
                    return homeController.isFlashSaleLoading.value ? CommonLoader() : TrendingNowSection();
                  },
                ),
                // Spacing.height(18),
                Obx(() {
                  if(homeController.productBannersList.isEmpty){
                    return SizedBox.shrink();
                  }
                  return Padding(
                    padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingMedium.h),
                    child: bannerCard(context, homeController.middleBannerController),
                  );
                },),

                Spacing.height(18),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingMedium.h),
                  child: Obx(() {
                    final profile = profileController.profileData.value;
                    final customerType = profile?.customerType ?? ApiParams.b2b;
                    final products = cWebHomeController.productTypeList
                        .map((p) => {
                              'id': p.id ?? '',
                              'name': p.name ?? '',
                              'image': (p.images != null && p.images!.isNotEmpty) ? p.images!.first : '',
                              'weight': p.weight ?? '0 kg',
                              'price': (p.pricePerKg != null && p.pricePerKg != 0)
                                  ? '₹${Constant.calculatePriceByCustomerType(
                                    customerType: customerType,pricePerKg: p.pricePerKg!, retailMarkupPercent: p.retailMarkupPercent ?? 0,).toStringAsFixed(2)}'
                                  : '₹0.00',
                              'mrp': p.mrp ?? '00',
                              'discount': p.offer ?? '00',
                              'offer': p.offer ?? '00',
                              'rating': p.averageRating?.toString() ?? '0.0',
                              'isLiked': p.isLiked?.toString() ?? 'false',
                              'notify': p.notify?.toString() ?? 'false'

                    }).toList();
                    return ProductRecommendationsView(
                      cWebHomeController: cWebHomeController,
                      cartController: cartController,
                      wishlistController: wishlistController,
                      showHeader: true,
                      searchQuery: homeController.searchQuery.value,
                      productsOverride: products,isShowAddToBag: true,
                      isLoading: cWebHomeController.isProductTypeLoading.value,
                      isAddToBagLoading: cartController.isAddToCartLoading.value,
                      isNotifyMeLoading: productsDetailController.isNotifyLoading.value,
                      productsDetailController: productsDetailController,
                      onAddToBag: (product) {
                        print("Adding to bag: ${product['name']}");
                        print("Adding to id: ${product['id']}");

                        if(product['notify'] == "true") {
                          productsDetailController.customerNotifyMe(productId: product['id']);
                        } else {
                          if (product['id'] != null && product['id']
                              .toString()
                              .isNotEmpty) {
                            cartController.postCartData(productId: (product['id'] ?? ""));
                          }
                        }
                      },
                      onFavorite: (product) {
                        if (product['id'] != null && product['id'].toString().isNotEmpty) {
                          final productId = product['id']!;

                          if(product['isLiked'] == 'false') {
                            wishlistController.addToWishlist(productId, onSuccess: (wishlistItemId) {
                              cWebHomeController.getProductsByType(cWebHomeController.selectedProductType.value);
                            });
                          } else {
                            wishlistController.removeFromWishList(productId: productId ?? '');
                            cWebHomeController.getProductsByType(cWebHomeController.selectedProductType.value);
                          }
                        }
                      },
                    );
                  }),
                ),
                Spacing.height(18),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingMedium.h),
                  child: Obx(() {
                    return cSubscriptionController.isSubscriptionPlansLoading.value ? CommonLoader() :
                    SubscriptionPackSection(title: 'Subscription pack',
                      subscriptionController: cSubscriptionController,
                      searchQuery: homeController.searchQuery.value,
                      onTap: (name) {
                        Get.to(() => CustomerMobileSubscriptionScreen());
                        // Get.to(() => SubscriptionListScreen(titleText:name));
                      },
                      seeAllOnTap: () {
                        Get.to(() => CustomerMobileSubscriptionScreen());
                      },
                    );
                  })
                ),
                Spacing.height(30),
              ]),
            ),
          ),
        ),
      ),
    );
  }

  void _updateCustomerType(bool isBusiness) {
    final profile = profileController.profileData.value;
    if (profile != null) {
      profileController.updateProfileData(
        firstName: profile.firstName,
        lastName: profile.lastName,
        email: profile.email ?? '',
        mobile: profile.mobile,
        address: profile.address ?? '',
        city: profile.city,
        province: profile.province ?? '',
        postalCode: profile.postalCode,
        country: profile.country,
        industry: profile.industry ?? '',
        customerType: isBusiness ? "b2b" : "b2c",
        shouldNavigateBack: false,
        showSnackbar: false,
      );
    }
  }

  Widget bannerCard(BuildContext context, PageController controller) {
    return Obx(() {
      if (homeController.isBannersLoading.value) {
        return CommonBannerCard(
          backgroundImage: "",
          title: "",
          subtitle: "",
          buttonText: "",
          onPressed: () {},
          isLoading: true,
        );
      }

      return SizedBox(
        height: 180.h,
        child: PageView.builder(
          controller: controller,
          itemCount: homeController.productBannersList.length,
          onPageChanged: (index) {
            homeController.currentBannerIndex.value = index;
          },
          itemBuilder: (context, index) {
            final banner = homeController.productBannersList[index];

            return Padding(
              padding: EdgeInsets.only(right: 8.w),
              child: CommonBannerCard(
                backgroundImage: banner.image ?? "",
                title: banner.title ?? "",
                subtitle: banner.description ?? "",
                buttonText: AppTexts.saveCO2,
                onPressed: () {},
                isLoading: false,
              ),
            );
          },
        ),
      );
    },);
  }
}