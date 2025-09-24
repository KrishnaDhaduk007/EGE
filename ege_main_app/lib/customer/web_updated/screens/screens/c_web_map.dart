import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';

import '../../../../../utils/colors.dart';
import '../../../../../utils/constant.dart';
import '../../../../farmer/controller/delivery_zone/delivery_zone_controller.dart';
import '../../../widgets/common_map_preview_widget.dart';
import '../../../widgets/common_text.dart';
import '../../../widgets/common_web_footer.dart';
import '../../../widgets/spacing_widget.dart';
import '../../c_web_widget/c_web_common_header_widget.dart';


class CWebMap extends StatefulWidget {
  const CWebMap({super.key});

  @override
  State<CWebMap> createState() => _CWebMapState();
}

class _CWebMapState extends State<CWebMap> {
  final DeliveryZoneController deliveryZoneController = Get.put(DeliveryZoneController());
  final pickup = LatLng(48.8584, 2.2945);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            CommonHeaderWidget(isTopBanner: true,),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
              SizedBox(height: 500,
                child: MapPreviewCard(
                latitude: pickup.latitude,
                longitude: pickup.longitude,
                markerLabel: "Pickup",
                height: MediaQuery.of(context).size.height,
                borderRadius: 0,
                            ),
              ),
                Spacing.height(45),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: Get.width * 0.09,vertical: 25),
                  child: CommonWebFooter(padding: EdgeInsets.zero),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
