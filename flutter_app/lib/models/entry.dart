class Entry {
  final String id;
  final String businessId;
  final DateTime date;
  final double amount;
  final String? note;

  Entry({
    required this.id,
    required this.businessId,
    required this.date,
    required this.amount,
    this.note,
  });

  factory Entry.fromJson(Map<String, dynamic> json) {
    return Entry(
      id: json['id'] as String,
      businessId: json['businessId'] as String,
      date: DateTime.parse(json['date'] as String),
      amount: (json['amount'] as num).toDouble(),
      note: json['note'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'businessId': businessId,
        'date': date.toIso8601String(),
        'amount': amount,
        'note': note,
      };
}
