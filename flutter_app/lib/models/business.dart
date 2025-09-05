import 'package:hive/hive.dart';
part 'business.g.dart';

@HiveType(typeId: 0)
class Business extends HiveObject {
  @HiveField(0)
  String id;
  @HiveField(1)
  String name;
  @HiveField(2)
  String? description;
  @HiveField(3)
  String? type;
  @HiveField(4)
  String? color;
  @HiveField(5)
  String? createdAt;
  @HiveField(6)
  String? status; // 'active', 'completed', 'paused'
  @HiveField(7)
  String? startDate;
  @HiveField(8)
  String? endDate;

  Business({
    required this.id,
    required this.name,
    this.description,
    this.type,
    this.color,
    this.createdAt,
    this.status = 'active',
    this.startDate,
    this.endDate,
  });

  factory Business.fromJson(Map<String, dynamic> json) {
    return Business(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String?,
      type: json['type'] as String?,
      color: json['color'] as String?,
      createdAt: json['createdAt'] as String?,
      status: json['status'] as String? ?? 'active',
      startDate: json['startDate'] as String?,
      endDate: json['endDate'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'description': description,
        'type': type,
        'color': color,
        'createdAt': createdAt,
        'status': status,
        'startDate': startDate,
        'endDate': endDate,
      };
}
