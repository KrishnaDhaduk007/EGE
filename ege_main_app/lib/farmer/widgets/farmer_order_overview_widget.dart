import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/farmer/widgets/common_paginated_list.dart';
import 'package:ege_main_app/model/pagination/pagination_model.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../screen/product_details/farmer_product_details_screen.dart';

class OrdersOverview extends StatelessWidget {
  final List<Map<String, dynamic>> orders;
  final Function()? viewBarcodeOnTap;
  final PaginationModel pagination;
  final Function(int page, int limit) onPageChanged;

  const OrdersOverview({super.key, required this.orders,this.viewBarcodeOnTap,  required this.pagination, required this.onPageChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.backGroundColor,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: CommonPaginatedList(
        pagination: pagination,
        onPageChanged: onPageChanged,
        items: orders,
        itemBuilder: (order) {
          return OrderOverviewItem(
            order: order,
            summaryRows: [
              OrderSummaryRow(label: "Price", value: order["price"]),
              OrderSummaryRow(label: "Stock", value: order["stock"]),
              OrderSummaryRow(label: "Total Billing", value: order["billing"]),
              OrderSummaryRow(label: "Date", value: order["date"]),
              OrderSummaryRow(
                label: "Payment",
                value: order["payment"],
                valueCheck: true,
                valueBoxColor: order["payment"] == "Paid" ? AppColors.softPinkBackground : Color(0xffFFF0E6),
                // valueColor:AppColors.pinkMagenta,
                valueColor: order["payment"] == "Paid" ? AppColors.pinkMagenta : AppColors.mediumOrange,
              ),
              OrderSummaryRow(
                label: "Status",
                value: order["status"],
                valueCheck: true,
                valueColor: order["status"] == "Collected"
                    ? AppColors.pinkMagenta
                    : AppColors.mediumOrange,
                valueBoxColor: order["status"] == "Collected" ? AppColors.softPinkBackground : Color(0xffFFF0E6),
              ),
            ],
            viewBarcodeOnTap: viewBarcodeOnTap,
          );
        },
      ),
    );
  }
}

class OrderOverviewItem extends StatelessWidget {
  final Map<String, dynamic> order;
  final List<OrderSummaryRow> summaryRows;
  final Function()? viewBarcodeOnTap;
  const OrderOverviewItem({
    super.key,
    required this.order,
    required this.summaryRows,this.viewBarcodeOnTap
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:EdgeInsets.symmetric(horizontal: 00.w,vertical:AppDimensions.paddingSmall.h ),
      // padding:EdgeInsets.symmetric(horizontal: AppDimensions.paddingMedium.w,vertical:AppDimensions.paddingSmall.h ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                height: 20.h,
                width: 20.w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color:AppColors.lightGray,width: 1.5.w),
                ),
              ),
              Spacing.width(16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CommonText(
                      text: order["name"],
                      fontSize: AppDimensions.fontMedium,
                      fontWeight: AppFontWeights.extraBold,
                      color: AppColors.buttonColor,
                    ),
                    Spacing.height(2),
                        CommonText(
                          text: order["id"],
                          color: AppColors.slateGray,
                          fontSize: AppDimensions.fontSmall,
                          fontWeight: AppFontWeights.semiBold,
                          overflow: TextOverflow.ellipsis,
                        ),
                        Spacing.width(4),
                        InkWell(
                          onTap: viewBarcodeOnTap,
                          child: CommonText(
                            text: 'View Barcode',
                            color: AppColors.pinkMagenta,
                            fontSize: AppDimensions.fontSmall,
                            fontWeight: AppFontWeights.bold,
                            decoration: TextDecoration.underline,
                            decorationColor: AppColors.pinkMagenta,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                  ],
                ),
              ),
            ],
          ),
          Spacing.height(16),
          ...summaryRows.map((row) {
            return Padding(
              padding:EdgeInsets.only(bottom: 12.h),
              child: OrderSummaryRow(
                label: row.label,
                value: row.value,
                valueCheck: row.valueCheck,
                valueColor: row.valueColor,
                valueBoxColor: row.valueBoxColor,
              ),
            );
          }),
          Divider(color: AppColors.lightGray),
        ],
      ),
    );
  }
}
