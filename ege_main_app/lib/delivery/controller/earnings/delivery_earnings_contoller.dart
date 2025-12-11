import 'package:ege_main_app/api_service/api_client.dart';
import 'package:ege_main_app/api_service/api_const.dart';
import 'package:ege_main_app/api_service/api_listener.dart';
import 'package:ege_main_app/delivery/model/earnings/delivery_earnings_model.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:get/get.dart';

class DEarningsController extends GetxController {
  var earningsData = Rxn<GetEarningsModel>();
  var isEarningsLoading = false.obs;

  void getEarningsData() {
    isEarningsLoading(true);

    ApiClient().getRequest<Map<String, dynamic>>(
      url: ApiConstant.deliveryEarningsUrl,
      listener: CommonApiResponseListener<Map<String, dynamic>>(
        onSuccessCallback: (data) {
          isEarningsLoading(false);

          earningsData.value = GetEarningsModel.fromJson(data);
        },
        onErrorCallback: (message, code) {
          isEarningsLoading(false);
          Constant().showCommonSnackBar(message: "Error: $message", isError: true);
        },
      ),
    );
  }

  // Helper method to get chart spots for earnings
  List<FlSpot> getEarningsChartSpots() {
    if (earningsData.value?.earningsChart != null && earningsData.value!.earningsChart!.isNotEmpty) {
      return earningsData.value!.earningsChart!
          .map((point) => FlSpot(point.x, point.y))
          .toList();
    }
    
    final earnings = earningsData.value?.totalEarnings;
    
    // Check if earnings is 0 or very low, show flat line
    if (earnings == null || earnings == 0 || (earnings is num && earnings <= 0)) {
      return const [
        FlSpot(0, 0.1),
        FlSpot(1, 0.1),
        FlSpot(2, 0.1),
        FlSpot(3, 0.1),
        FlSpot(4, 0.1),
        FlSpot(5, 0.1),
        FlSpot(6, 0.1),
      ];
    }
    
    // Generate chart based on actual earnings amount
    final earningsValue = (earnings is num) ? earnings.toDouble() : double.tryParse(earnings.toString()) ?? 0.0;
    final maxHeight = (earningsValue / 1000).clamp(0.5, 3.0); // Scale: ₹1000 = 1 unit height, max 3 units
    
    return [
      FlSpot(0, maxHeight * 0.3),
      FlSpot(1, maxHeight * 0.7),
      FlSpot(2, maxHeight * 0.5),
      FlSpot(3, maxHeight * 0.9),
      FlSpot(4, maxHeight * 0.6),
      FlSpot(5, maxHeight * 1.0),
      FlSpot(6, maxHeight * 0.8),
    ];
  }

  // Helper method to get chart spots for bonus
  List<FlSpot> getBonusChartSpots() {
    if (earningsData.value?.bonusChart != null && earningsData.value!.bonusChart!.isNotEmpty) {
      return earningsData.value!.bonusChart!
          .map((point) => FlSpot(point.x, point.y))
          .toList();
    }
    
    final bonus = earningsData.value?.bonus;
    
    // Check if bonus is 0 or very low, show flat line
    if (bonus == null || bonus == 0 || (bonus is num && bonus <= 0)) {
      return const [
        FlSpot(0, 0.1),
        FlSpot(1, 0.1),
        FlSpot(2, 0.1),
        FlSpot(3, 0.1),
        FlSpot(4, 0.1),
        FlSpot(5, 0.1),
        FlSpot(6, 0.1),
      ];
    }
    
    // Generate chart based on actual bonus amount
    final bonusValue = (bonus is num) ? bonus.toDouble() : double.tryParse(bonus.toString()) ?? 0.0;
    final maxHeight = (bonusValue / 500).clamp(0.3, 2.0); // Scale: ₹500 = 1 unit height, max 2 units
    
    return [
      FlSpot(0, maxHeight * 0.4),
      FlSpot(1, maxHeight * 0.8),
      FlSpot(2, maxHeight * 0.6),
      FlSpot(3, maxHeight * 1.0),
      FlSpot(4, maxHeight * 0.7),
      FlSpot(5, maxHeight * 0.9),
      FlSpot(6, maxHeight * 0.8),
    ];
  }

  // Helper method to get chart spots for delivery
  List<FlSpot> getDeliveryChartSpots() {
    if (earningsData.value?.deliveryChart != null && earningsData.value!.deliveryChart!.isNotEmpty) {
      return earningsData.value!.deliveryChart!
          .map((point) => FlSpot(point.x, point.y))
          .toList();
    }
    
    final deliveryCount = earningsData.value?.deliveryCount;
    
    // Check if delivery count is 0 or very low, show flat line
    if (deliveryCount == null || deliveryCount == 0 || (deliveryCount is num && deliveryCount <= 0)) {
      return const [
        FlSpot(0, 0.1),
        FlSpot(1, 0.1),
        FlSpot(2, 0.1),
        FlSpot(3, 0.1),
        FlSpot(4, 0.1),
        FlSpot(5, 0.1),
        FlSpot(6, 0.1),
      ];
    }
    
    // Generate chart based on actual delivery count
    final deliveryValue = (deliveryCount is num) ? deliveryCount.toDouble() : double.tryParse(deliveryCount.toString()) ?? 0.0;
    final maxHeight = (deliveryValue / 10).clamp(0.4, 2.5); // Scale: 10 deliveries = 1 unit height, max 2.5 units
    
    return [
      FlSpot(0, maxHeight * 0.5),
      FlSpot(1, maxHeight * 0.8),
      FlSpot(2, maxHeight * 0.6),
      FlSpot(3, maxHeight * 1.0),
      FlSpot(4, maxHeight * 0.7),
      FlSpot(5, maxHeight * 0.9),
      FlSpot(6, maxHeight * 0.8),
    ];
  }
}
