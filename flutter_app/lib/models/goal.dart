
import 'package:hive/hive.dart';
part 'goal.g.dart';

@HiveType(typeId: 10)
class BusinessGoal {
  @HiveField(0)
  String businessId;
  @HiveField(1)
  double percentage;

  BusinessGoal({required this.businessId, required this.percentage});
}

@HiveType(typeId: 1)
class Goal extends HiveObject {
  @HiveField(0)
  String title;
  @HiveField(1)
  String? description;
  @HiveField(2)
  double targetAmount;
  @HiveField(3)
  String? deadline;
  @HiveField(4)
  List<BusinessGoal>? businesses;
  @HiveField(5)
  int? progress;

  Goal({
    required this.title,
    this.description,
    required this.targetAmount,
    this.deadline,
    this.businesses,
    this.progress,
  });

  factory Goal.fromJson(Map<String, dynamic> json) {
    return Goal(
      title: json['title'] as String,
      description: json['description'] as String?,
      targetAmount: (json['targetAmount'] as num).toDouble(),
      deadline: json['deadline'] as String?,
      businesses: json['businesses'] != null
          ? (json['businesses'] as List)
              .map((b) => BusinessGoal(
                    businessId: b['businessId'],
                    percentage: (b['percentage'] as num).toDouble(),
                  ))
              .toList()
          : null,
      progress: json['progress'] as int?,
    );
  }

  Map<String, dynamic> toJson() => {
        'title': title,
        'description': description,
        'targetAmount': targetAmount,
        'deadline': deadline,
        'businesses': businesses?.map((b) => {
              'businessId': b.businessId,
              'percentage': b.percentage,
            }).toList(),
        'progress': progress,
      };
}
