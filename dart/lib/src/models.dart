/// Response models for the URL Title API.

/// API Response wrapper.
class UrltitleResponse {
  final String status;
  final dynamic error;
  final UrltitleData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  UrltitleResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory UrltitleResponse.fromJson(Map<String, dynamic> json) => UrltitleResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? UrltitleData.fromJson(json['data']) : null,
    premium: json['premium'] != null ? PremiumInfo.fromJson(json['premium']) : null,
  );

  Map<String, dynamic> toJson() => {
    'status': status,
    if (error != null) 'error': error,
    if (data != null) 'data': data,
    if (premium != null) 'premium': premium!.toJson(),
  };
}

/// Describes fields the current plan does not unlock. Locked fields arrive as null
/// in [data], and [lockedFields] names them (nested ones use dot paths).
class PremiumInfo {
  final String? message;
  final String? upgradeUrl;
  final List<String>? lockedFields;

  PremiumInfo({this.message, this.upgradeUrl, this.lockedFields});

  factory PremiumInfo.fromJson(Map<String, dynamic> json) => PremiumInfo(
    message: json['message'] as String?,
    upgradeUrl: json['upgrade_url'] as String?,
    lockedFields: (json['locked_fields'] as List?)?.map((e) => e.toString()).toList(),
  );

  Map<String, dynamic> toJson() => {
    if (message != null) 'message': message,
    if (upgradeUrl != null) 'upgrade_url': upgradeUrl,
    if (lockedFields != null) 'locked_fields': lockedFields,
  };
}

/// Response data for the URL Title API.

class UrltitleData {
  String? title;
  List<String>? h1;

  UrltitleData({
    this.title,
    this.h1,
  });

  factory UrltitleData.fromJson(Map<String, dynamic> json) => UrltitleData(
      title: json['title'],
      h1: (json['h1'] as List?)?.cast<String>(),
    );
}

class UrltitleRequest {
  String url;

  UrltitleRequest({
    required this.url,
  });

  Map<String, dynamic> toJson() => {
      'url': url,
    };
}
