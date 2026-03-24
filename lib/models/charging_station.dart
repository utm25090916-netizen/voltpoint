import '../widgets/status_badge_widget.dart';

enum ConnectorType { ccs, chademo, type2, tesla, j1772 }

class ConnectorInfo {
  final ConnectorType type;
  final double powerKw;
  final double priceMxn;
  final int available;
  final int total;

  const ConnectorInfo({
    required this.type,
    required this.powerKw,
    required this.priceMxn,
    required this.available,
    required this.total,
  });

  factory ConnectorInfo.fromMap(Map<String, dynamic> map) {
    return ConnectorInfo(
      type: _connectorFromString(map['type'] as String),
      powerKw: (map['powerKw'] as num).toDouble(),
      priceMxn: (map['priceMxn'] as num).toDouble(),
      available: map['available'] as int,
      total: map['total'] as int,
    );
  }

  static ConnectorType _connectorFromString(String v) {
    switch (v) {
      case 'ccs':
        return ConnectorType.ccs;
      case 'chademo':
        return ConnectorType.chademo;
      case 'type2':
        return ConnectorType.type2;
      case 'tesla':
        return ConnectorType.tesla;
      case 'j1772':
        return ConnectorType.j1772;
      default:
        return ConnectorType.type2;
    }
  }

  String get typeName {
    switch (type) {
      case ConnectorType.ccs:
        return 'CCS';
      case ConnectorType.chademo:
        return 'CHAdeMO';
      case ConnectorType.type2:
        return 'Tipo 2';
      case ConnectorType.tesla:
        return 'Tesla SC';
      case ConnectorType.j1772:
        return 'J1772';
    }
  }
}

class StationReview {
  final String authorName;
  final double rating;
  final String comment;
  final String date;
  final String avatarUrl;
  final String semanticLabel;

  const StationReview({
    required this.authorName,
    required this.rating,
    required this.comment,
    required this.date,
    required this.avatarUrl,
    required this.semanticLabel,
  });

  factory StationReview.fromMap(Map<String, dynamic> map) {
    return StationReview(
      authorName: map['authorName'] as String,
      rating: (map['rating'] as num).toDouble(),
      comment: map['comment'] as String,
      date: map['date'] as String,
      avatarUrl: map['avatarUrl'] as String,
      semanticLabel: map['semanticLabel'] as String,
    );
  }
}

class ChargingStation {
  final String id;
  final String name;
  final String address;
  final String city;
  final double lat;
  final double lng;
  final StationStatus status;
  final List<ConnectorInfo> connectors;
  final double rating;
  final int reviewCount;
  final String hours;
  final String phone;
  final String imageUrl;
  final String semanticLabel;
  final List<StationReview> reviews;
  final double distanceKm;

  const ChargingStation({
    required this.id,
    required this.name,
    required this.address,
    required this.city,
    required this.lat,
    required this.lng,
    required this.status,
    required this.connectors,
    required this.rating,
    required this.reviewCount,
    required this.hours,
    required this.phone,
    required this.imageUrl,
    required this.semanticLabel,
    required this.reviews,
    required this.distanceKm,
  });

  double get minPriceMxn {
    if (connectors.isEmpty) return 0;
    return connectors.map((c) => c.priceMxn).reduce((a, b) => a < b ? a : b);
  }

  int get availableConnectors {
    return connectors.fold(0, (sum, c) => sum + c.available);
  }

  int get totalConnectors {
    return connectors.fold(0, (sum, c) => sum + c.total);
  }

  factory ChargingStation.fromMap(Map<String, dynamic> map) {
    return ChargingStation(
      id: map['id'] as String,
      name: map['name'] as String,
      address: map['address'] as String,
      city: map['city'] as String,
      lat: (map['lat'] as num).toDouble(),
      lng: (map['lng'] as num).toDouble(),
      status: _statusFromString(map['status'] as String),
      connectors: (map['connectors'] as List<Map<String, dynamic>>)
          .map(ConnectorInfo.fromMap)
          .toList(),
      rating: (map['rating'] as num).toDouble(),
      reviewCount: map['reviewCount'] as int,
      hours: map['hours'] as String,
      phone: map['phone'] as String,
      imageUrl: map['imageUrl'] as String,
      semanticLabel: map['semanticLabel'] as String,
      reviews: (map['reviews'] as List<Map<String, dynamic>>)
          .map(StationReview.fromMap)
          .toList(),
      distanceKm: (map['distanceKm'] as num).toDouble(),
    );
  }

  static StationStatus _statusFromString(String v) {
    switch (v) {
      case 'available':
        return StationStatus.available;
      case 'occupied':
        return StationStatus.occupied;
      case 'outOfService':
        return StationStatus.outOfService;
      case 'maintenance':
        return StationStatus.maintenance;
      default:
        return StationStatus.available;
    }
  }
}
