// CedarBin - Rental Constants
class RentalConstants {
  static const String statusDraft = 'draft';
  static const String statusConfirmed = 'confirmed';
  static const String statusActive = 'active';
  static const String statusPartiallyReturned = 'partially_returned';
  static const String statusReturned = 'returned';
  static const String statusOverdue = 'overdue';
  static const String statusCancelled = 'cancelled';

  static const String equipmentAvailable = 'available';
  static const String equipmentRented = 'rented';
  static const String equipmentMaintenance = 'maintenance';
  static const String equipmentArchived = 'archived';

  static const String conditionNew = 'new';
  static const String conditionGood = 'good';
  static const String conditionFair = 'fair';
  static const String conditionDamaged = 'damaged';

  static const String unitHour = 'hour';
  static const String unitDay = 'day';
  static const String unitWeek = 'week';
  static const String unitMonth = 'month';

  static const String transactionDepositReceived = 'deposit_received';
  static const String transactionPaymentReceived = 'payment_received';
  static const String transactionDepositRefunded = 'deposit_refunded';
  static const String transactionDepositRetained = 'deposit_retained';
  static const String transactionAdjustment = 'adjustment';

  static const String paymentCash = 'cash';
  static const String paymentCard = 'card';
  static const String paymentTransfer = 'transfer';
  static const String paymentOther = 'other';

  static const List<String> defaultCategories = [
    'Heartwood',
    'Sapwood',
    'Knot',
    'Bark',
    'Needle',
    'Cone',
    'Root',
    'Other Chests',
  ];

  static const String dateFormat = 'yyyy-MM-dd';
  static const String dateTimeFormat = 'yyyy-MM-dd HH:mm';
  static const String displayDateFormat = 'MMM dd, yyyy';
  static const String displayDateTimeFormat = 'MMM dd, yyyy HH:mm';
}
