/// Added 16/09
class GetVehiclesDetailModel {
  final String id;
  final String userId;
  final String vehicleType;
  final String vehicleName;
  final String registrationNumber;
  final String ownerName;
  final String insuranceAndPUC;
  final String rcBook;
  final List<String> vehiclePhotos;
  final String status;
  final String createdAt;
  final String updatedAt;

  GetVehiclesDetailModel({
    required this.id,
    required this.userId,
    required this.vehicleType,
    required this.vehicleName,
    required this.registrationNumber,
    required this.ownerName,
    required this.insuranceAndPUC,
    required this.rcBook,
    required this.vehiclePhotos,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  factory GetVehiclesDetailModel.fromJson(Map<String, dynamic> json) {
    return GetVehiclesDetailModel(
      id: json["_id"] ?? "",
      userId: json["userId"] ?? "",
      vehicleType: json["vehicleType"] ?? "",
      vehicleName: json["vehicleName"] ?? "",
      registrationNumber: json["registrationNumber"] ?? "",
      ownerName: json["ownerName"] ?? "",
      insuranceAndPUC: json["insuranceAndPUC"] ?? "",
      rcBook: json["rcBook"] ?? "",
      vehiclePhotos: (json["vehiclePhotos"] as List<dynamic>?)?.map((e) => e.toString()).toList() ?? [],
      status: json["status"] ?? "",
      createdAt: json["createdAt"] ?? "",
      updatedAt: json["updatedAt"] ?? "",
    );
  }
}
