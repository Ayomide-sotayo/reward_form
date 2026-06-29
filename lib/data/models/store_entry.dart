import 'package:hive/hive.dart';
import 'package:uuid/uuid.dart';

part 'store_entry.g.dart';

@HiveType(typeId: 0)
class StoreEntry extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String storeName;

  @HiveField(2)
  final String address;

  @HiveField(3)
  final String storePhone;

  @HiveField(4)
  final String contactName;

  @HiveField(5)
  final String contactPhone;

  @HiveField(6)
  final String contactRole;

  @HiveField(7)
  final String lga;

  @HiveField(8)
  final double latitude;

  @HiveField(9)
  final double longitude;

  @HiveField(10)
  final DateTime createdAt;

  @HiveField(11)
  bool isSynced;

  StoreEntry({
    String? id,
    required this.storeName,
    required this.address,
    required this.storePhone,
    required this.contactName,
    required this.contactPhone,
    required this.contactRole,
    required this.lga,
    required this.latitude,
    required this.longitude,
    DateTime? createdAt,
    this.isSynced = false,
  })  : id = id ?? const Uuid().v4(),
        createdAt = createdAt ?? DateTime.now();

  Map<String, dynamic> toMap() => {
        'id': id,
        'storeName': storeName,
        'address': address,
        'storePhone': storePhone,
        'contactName': contactName,
        'contactPhone': contactPhone,
        'contactRole': contactRole,
        'lga': lga,
        'latitude': latitude,
        'longitude': longitude,
        'createdAt': createdAt.toIso8601String(),
      };
}