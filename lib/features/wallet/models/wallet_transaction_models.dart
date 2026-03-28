class WalletModel {
  final String userId;
  final double balance;

  WalletModel({
    required this.userId,
    required this.balance,
  });

  factory WalletModel.fromJson(Map<String, dynamic> json) {
    return WalletModel(
      userId: json['user_id'] as String,
      balance: (json['balance'] as num).toDouble(),
    );
  }
}

class TransactionModel {
  final String id;
  final String senderId;
  final String receiverId;
  final double amount;
  final String status;
  final DateTime createdAt;
  
  // Optional relations fields (Joined from users table)
  final String? receiverName;
  final String? senderName;

  TransactionModel({
    required this.id,
    required this.senderId,
    required this.receiverId,
    required this.amount,
    required this.status,
    required this.createdAt,
    this.receiverName,
    this.senderName,
  });

  factory TransactionModel.fromJson(Map<String, dynamic> json) {
    return TransactionModel(
      id: json['id'] as String,
      senderId: json['sender_id'] as String,
      receiverId: json['receiver_id'] as String,
      amount: (json['amount'] as num).toDouble(),
      status: json['status'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
      receiverName: json['receiver_users']?['full_name'], // Adjust based on join structure
      senderName: json['sender_users']?['full_name'],
    );
  }
}
