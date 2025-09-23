  import 'package:ege_main_app/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:latlong2/latlong.dart';

class MapPreviewCard extends StatelessWidget {
  final double latitude;
  final double longitude;
  final String? markerLabel;
  final double height;
  final double borderRadius;

  const MapPreviewCard({
    super.key,
    required this.latitude,
    required this.longitude,
    this.markerLabel,
    this.height = 150,
    this.borderRadius = 12,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius.r),
        border: Border.all(color: AppColors.lightGray, width: 1.w),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(borderRadius.r),
        child: FlutterMap(
          options: MapOptions(
            initialCenter: LatLng(latitude, longitude),
            initialZoom: 15.0,
            interactionOptions: const InteractionOptions(
              flags: InteractiveFlag.none,
            ),
          //   interactiveFlags: InteractiveFlag.none,
          ),
          children: [
            TileLayer(
              urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
              userAgentPackageName: 'com.example.ege_main_app',
            ),
            MarkerLayer(
              markers: [
                Marker(
                  point: LatLng(latitude, longitude),
                  width: 40.w,
                  height: 40.h,
                  // builder: (ctx) =>
                   child:Column(
                    children: [
                      Icon(Icons.location_pin, color: Colors.red, size: 24.r),
                      if (markerLabel != null)
                        Text(
                          markerLabel!,
                          style: const TextStyle(
                            color: AppColors.backGroundColor,
                            backgroundColor: AppColors.blackColor,
                            fontSize: 10,
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

