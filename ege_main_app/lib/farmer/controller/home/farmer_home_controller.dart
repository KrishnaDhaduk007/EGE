import 'package:ege_main_app/api_service/api_client.dart';
import 'package:ege_main_app/api_service/api_const.dart';
import 'package:ege_main_app/api_service/api_listener.dart';
import 'package:ege_main_app/customer/models/dashboard/dashboard_model.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/scheduler.dart';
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

  List<MonthlySalesData> _fullMonthlySalesData = <MonthlySalesData>[];

  final List<String> rangeLabels = const ['Week', 'Month', 'Last 3 Months', '1 Year',];

  final Map<String, String> rangeQueryValues = const {
    'Week': 'week',
    'Month': 'month',
    'Last 3 Months': '3_months',
    '1 Year': '1_year',
  };

  RxString selectedRangeLabel = 'Month'.obs;

  @override
  void onInit() {
    super.onInit();
    // Delay API call until after build phase to prevent setState during build error
    SchedulerBinding.instance.addPostFrameCallback((_) {
      // Only call getDashboardData if data is not already loaded
      if (dashboardData.value == null) {
        getDashboardData();
      }
    });
  }

  /// N. 30/06
  void getDashboardData({String? rangeLabel}) {
    if (rangeLabel != null) {
      selectedRangeLabel.value = rangeLabel;
      if (dashboardData.value != null && _fullMonthlySalesData.isNotEmpty) {
        _applyRangeFilter(selectedRangeLabel.value);
        return;
      }
    }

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
    _fullMonthlySalesData = data;
    months.value = _fullMonthlySalesData.map((e) => e.month).toList();
    _applyRangeFilter(selectedRangeLabel.value);
  }

  void _applyRangeFilter(String label) {
    int count;
    switch (label) {
      case 'Week':
        _applyCurrentWeekLogic();
        return;
      case 'Month':
        _applyCurrentMonthDailyLogic();
        return;
      case 'Last 3 Months':
        count = 3;
        break;
      case '1 Year':
        count = 12;
        break;
      default:
        count = 6;
    }

    final DateTime endMonth = _latestDataMonth() ?? DateTime.now();
    months.value = _buildYearLabels(endMonth);

    final Map<String, double> byYm = _buildSalesMap();

    final int startM = (endMonth.month - count + 1).clamp(1, endMonth.month);
    final List<FlSpot> spots = <FlSpot>[];
    for (int m = startM; m <= endMonth.month; m++) {
      final String key = '${endMonth.year}-${m.toString().padLeft(2, '0')}';
      final double y = byYm[key] ?? 0.0;
      final double x = (m - 1).toDouble();
      spots.add(FlSpot(x, y));
    }
    monthlySalesSpots.value = spots;
  }

  void _applyCurrentMonthDailyLogic() {
    final DateTime endMonth = _latestDataMonth() ?? DateTime.now();
    final int daysInMonth = DateTime(endMonth.year, endMonth.month + 1, 0).day;

    months.value = List<String>.generate(daysInMonth, (i) => (i + 1).toString());

    final Map<String, double> byYm = _buildSalesMap();
    final String key = '${endMonth.year}-${endMonth.month.toString().padLeft(2, '0')}';
    final double monthTotal = byYm[key] ?? 0.0;
    final double perDay = daysInMonth > 0 ? (monthTotal / daysInMonth) : 0.0;

    final List<FlSpot> spots = <FlSpot>[];
    for (int i = 0; i < daysInMonth; i++) {
      spots.add(FlSpot(i.toDouble(), perDay));
    }
    monthlySalesSpots.value = spots;
  }

  int? _monthStrToNum(String m) {
    final s = m.trim().toLowerCase();
    const map = {
      'jan': 1, 'january': 1,
      'feb': 2, 'february': 2,
      'mar': 3, 'march': 3,
      'apr': 4, 'april': 4,
      'may': 5,
      'jun': 6, 'june': 6,
      'jul': 7, 'july': 7,
      'aug': 8, 'august': 8,
      'sep': 9, 'sept': 9, 'september': 9,
      'oct': 10, 'october': 10,
      'nov': 11, 'november': 11,
      'dec': 12, 'december': 12,
    };
    final k = s.length >= 3 ? s.substring(0, 3) : s;
    return map[s] ?? map[k];
  }

  DateTime? _latestDataMonth() {
    DateTime? latest;
    for (final e in _fullMonthlySalesData) {
      final m = _monthStrToNum(e.month);
      if (m == null || e.year == 0) continue;
      final dt = DateTime(e.year, m, 1);
      if (latest == null || dt.isAfter(latest!)) latest = dt;
    }
    return latest;
  }

  List<String> _buildYearLabels(DateTime endMonth) {
    const monthAbbr = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    return List<String>.generate(endMonth.month, (i) => monthAbbr[i]);
  }

  Map<String, double> _buildSalesMap() {
    final Map<String, double> byYm = {};
    for (final e in _fullMonthlySalesData) {
      final mNum = _monthStrToNum(e.month);
      if (mNum == null || e.year == 0) continue;
      final key = '${e.year}-${mNum.toString().padLeft(2, '0')}';
      byYm[key] = e.sales;
    }
    return byYm;
  }

  void _applyCurrentWeekLogic() {
    final DateTime now = DateTime.now();
    final int weekday = now.weekday; // 1=Mon..7=Sun
    final DateTime monday = now.subtract(Duration(days: weekday - 1));

    const List<String> wk = ['Mon','Tue','Wed','Thu','Fri','Sat','Sun'];
    months.value = List<String>.from(wk);

    final Map<String, double> byYm = _buildSalesMap();
    final List<FlSpot> spots = <FlSpot>[];
    for (int i = 0; i < 7; i++) {
      final DateTime d = monday.add(Duration(days: i));
      final String key = '${d.year}-${d.month.toString().padLeft(2, '0')}';
      final double monthTotal = byYm[key] ?? 0.0;
      final int daysInMonth = DateTime(d.year, d.month + 1, 0).day;
      final double perDay = daysInMonth > 0 ? (monthTotal / daysInMonth) : 0.0;
      spots.add(FlSpot(i.toDouble(), perDay));
    }
    monthlySalesSpots.value = spots;
  }
}
