import 'package:hive/hive.dart';

part 'transaction.g.dart';

@HiveType(typeId: 3)
class Transaction extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  double amount;

  @HiveField(2)
  String description;

  @HiveField(3)
  String type; // 'income' or 'expense'

  @HiveField(4)
  String businessId;

  @HiveField(5)
  String date;

  Transaction({
    required this.id,
    required this.amount,
    required this.description,
    required this.type,
    required this.businessId,
    required this.date,
  });
}
