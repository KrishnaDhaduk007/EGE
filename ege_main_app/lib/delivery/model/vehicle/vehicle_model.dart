/// Added 16/09
class GetVehiclesModel {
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
  final int v;

  GetVehiclesModel({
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
    required this.v,
  });

  factory GetVehiclesModel.fromJson(Map<String, dynamic> json) {
    return GetVehiclesModel(
      id: json["_id"] ?? "",
      userId: json["userId"] ?? "",
      vehicleType: json["vehicleType"] ?? "",
      vehicleName: json["vehicleName"] ?? "",
      registrationNumber: json["registrationNumber"] ?? "",
      ownerName: json["ownerName"] ?? "",
      insuranceAndPUC: json["insuranceAndPUC"] ?? "",
      rcBook: json["rcBook"] ?? "",
      vehiclePhotos: List<String>.from(json["vehiclePhotos"] ?? []),
      status: json["status"] ?? "",
      createdAt: json["createdAt"] ?? "",
      updatedAt: json["updatedAt"] ?? "",
      v: json["__v"] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "_id": id,
      "userId": userId,
      "vehicleType": vehicleType,
      "vehicleName": vehicleName,
      "registrationNumber": registrationNumber,
      "ownerName": ownerName,
      "insuranceAndPUC": insuranceAndPUC,
      "rcBook": rcBook,
      "vehiclePhotos": vehiclePhotos,
      "status": status,
      "createdAt": createdAt,
      "updatedAt": updatedAt,
      "__v": v,
    };
  }
}
