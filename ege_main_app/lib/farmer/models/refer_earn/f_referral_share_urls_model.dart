/// Added 18-09
class ReferralShareUrlsResponse {
  final bool success;
  final ShareUrlsData data;

  ReferralShareUrlsResponse({
    required this.success,
    required this.data,
  });

  factory ReferralShareUrlsResponse.fromJson(Map<String, dynamic> json) {
    return ReferralShareUrlsResponse(
      success: json['success'] ?? false,
      data: ShareUrlsData.fromJson(json['data'] ?? {}),
    );
  }
}

class ShareUrlsData {
  final String whatsapp;
  final String sms;
  final String message;
  final String referralCode;

  ShareUrlsData({
    required this.whatsapp,
    required this.sms,
    required this.message,
    required this.referralCode,
  });

  factory ShareUrlsData.fromJson(Map<String, dynamic> json) {
    return ShareUrlsData(
      whatsapp: json['whatsapp'] ?? "",
      sms: json['sms'] ?? "",
      message: json['message'] ?? "",
      referralCode: json['referralCode'] ?? "",
    );
  }
}
