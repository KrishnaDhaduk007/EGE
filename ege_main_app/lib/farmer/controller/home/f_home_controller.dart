import 'package:ege_main_app/apiservice/api_client.dart';
import 'package:ege_main_app/apiservice/api_const.dart';
import 'package:ege_main_app/apiservice/api_listener.dart';
import 'package:ege_main_app/apiservice/api_params.dart';
import 'package:ege_main_app/customer/models/dashboard/dashboard_model.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:get/get.dart';
// final List<Map<String, dynamic>> statsData = const [
//   {
//     'title': 'New Net Income',
//     'value': '£8,245.00',
//     'subtitle': null,
//     'change': '- 0,5%',
//     'changeColor': Color(0xffFD6A6A),
//     'icon': "dollar_circle_image.svg",
//   },
//   {
//     'title': 'Total Order',
//     'value': '1,256',
//     'subtitle': null,
//     'change': '+ 1,0%',
//     'changeColor': AppColors.pinkMagenta,
//     'icon': "shopping_image.svg",
//   },
//   {
//     'title': 'Average Sales',
//     'value': '£431.00',
//     'subtitle': null,
//     'change': '+ 1,0%',
//     'changeColor': AppColors.pinkMagenta,
//     'icon': "tag_image.svg",
//   },
//   {
//     'title': 'Total Goods Sales',
//     'value': '456K',
//     'subtitle': '(in kg)',
//     'change': '- 25%',
//     'changeColor': Color(0xffFD6A6A),
//     'icon': "eye_image.svg",
//   },
// ];
class FHomeController extends GetxController {

  /// N. 30/06
  Rxn<DashboardModel> dashboardData = Rxn<DashboardModel>();
  RxBool isLoading = false.obs;
  RxList<FlSpot> monthlySalesSpots = <FlSpot>[].obs;
  RxList<String> months = <String>[].obs;

  @override
  void onInit() {
    super.onInit();
    getDashboardData();
  }

  /// N. 30/06
  void getDashboardData() {
    isLoading(true);

    ApiClient().getRequest<Map<String, dynamic>>(
      url: ApiConstant.fDashboardUrl,
      listener: CommonApiResponseListener<Map<String, dynamic>>(
        onSuccessCallback: (data) {

          dashboardData.value = DashboardModel.fromJson(data);
          _updateChartData(dashboardData.value?.monthlySalesData ?? []);

          print("dashboardData===>${dashboardData.value}");
          isLoading(false);
        },
        onErrorCallback: (message, code) {
          isLoading(false);

          print("Dashboard API Error: $message ($code)");
        },
      ),
    );
  }

  void _updateChartData(List<MonthlySalesData> data) {
    monthlySalesSpots.value = data.asMap().entries.map((entry) {
      int index = entry.key;
      double sales = entry.value.sales;
      return FlSpot(index.toDouble(), sales);
    }).toList();

    months.value = data.map((e) => e.month).toList();
  }
}
