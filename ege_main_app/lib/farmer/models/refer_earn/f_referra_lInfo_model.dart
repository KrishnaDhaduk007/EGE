/// Added 18-09
class ReferralInfoResponse {
  final bool success;
  final ReferralData data;

  ReferralInfoResponse({required this.success, required this.data});

  factory ReferralInfoResponse.fromJson(Map<String, dynamic> json) {
    return ReferralInfoResponse(
      success: json['success'] ?? false,
      data: ReferralData.fromJson(json['data'] ?? {}),
    );
  }
}

class ReferralData {
  final User user;
  final Stats stats;
  final List<RecentReferral> recentReferrals;
  final ShareUrls shareUrls;

  ReferralData({
    required this.user,
    required this.stats,
    required this.recentReferrals,
    required this.shareUrls,
  });

  factory ReferralData.fromJson(Map<String, dynamic> json) {
    return ReferralData(
      user: User.fromJson(json['user'] ?? {}),
      stats: Stats.fromJson(json['stats'] ?? {}),
      recentReferrals: (json['recentReferrals'] as List<dynamic>? ?? [])
          .map((e) => RecentReferral.fromJson(e))
          .toList(),
      shareUrls: ShareUrls.fromJson(json['shareUrls'] ?? {}),
    );
  }
}

class User {
  final String name;
  final String mobile;
  final String referralCode;
  final int totalEarnings;

  User({
    required this.name,
    required this.mobile,
    required this.referralCode,
    required this.totalEarnings,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      name: json['name'] ?? "",
      mobile: json['mobile'] ?? "",
      referralCode: json['referralCode'] ?? "",
      totalEarnings: json['totalEarnings'] ?? 0,
    );
  }
}

class Stats {
  final int totalReferrals;
  final int completedReferrals;
  final int pendingReferrals;
  final int rewardPerReferral;

  Stats({
    required this.totalReferrals,
    required this.completedReferrals,
    required this.pendingReferrals,
    required this.rewardPerReferral,
  });

  factory Stats.fromJson(Map<String, dynamic> json) {
    return Stats(
      totalReferrals: json['totalReferrals'] ?? 0,
      completedReferrals: json['completedReferrals'] ?? 0,
      pendingReferrals: json['pendingReferrals'] ?? 0,
      rewardPerReferral: json['rewardPerReferral'] ?? 0,
    );
  }
}

class ShareUrls {
  final String whatsapp;
  final String sms;

  ShareUrls({
    required this.whatsapp,
    required this.sms,
  });

  factory ShareUrls.fromJson(Map<String, dynamic> json) {
    return ShareUrls(
      whatsapp: json['whatsapp'] ?? "",
      sms: json['sms'] ?? "",
    );
  }
}

// ------------------ New classes for recent referrals ------------------

class RecentReferral {
  final String id;
  final ReferredUser referredUser;
  final String status;
  final int rewardAmount;
  final DateTime createdAt;

  RecentReferral({
    required this.id,
    required this.referredUser,
    required this.status,
    required this.rewardAmount,
    required this.createdAt,
  });

  factory RecentReferral.fromJson(Map<String, dynamic> json) {
    return RecentReferral(
      id: json['id'] ?? "",
      referredUser: ReferredUser.fromJson(json['referredUser'] ?? {}),
      status: json['status'] ?? "",
      rewardAmount: json['rewardAmount'] ?? 0,
      createdAt: DateTime.tryParse(json['createdAt'] ?? "") ?? DateTime.now(),
    );
  }
}

class ReferredUser {
  final String name;
  final String mobile;
  final String email;
  final DateTime joinedAt;

  ReferredUser({
    required this.name,
    required this.mobile,
    required this.email,
    required this.joinedAt,
  });

  factory ReferredUser.fromJson(Map<String, dynamic> json) {
    return ReferredUser(
      name: json['name'] ?? "",
      mobile: json['mobile'] ?? "",
      email: json['email'] ?? "",
      joinedAt: DateTime.tryParse(json['joinedAt'] ?? "") ?? DateTime.now(),
    );
  }
}
