class WaterUsage {
  final double amount;
  final DateTime timestamp;
  final double latitude;
  final double longitude;

  WaterUsage({
    required this.amount,
    required this.timestamp,
    required this.latitude,
    required this.longitude,
  });

  factory WaterUsage.fromJson(Map<String, dynamic> json) {
    return WaterUsage(
      amount: json['amount'].toDouble(),
      timestamp: DateTime.parse(json['timestamp']),
      latitude: json['latitude'].toDouble(),
      longitude: json['longitude'].toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'amount': amount,
      'timestamp': timestamp.toIso8601String(),
      'latitude': latitude,
      'longitude': longitude,
    };
  }
}