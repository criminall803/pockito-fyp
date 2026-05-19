import 'package:hive_flutter/hive_flutter.dart';
import '../models/transaction_model.dart';

class DatabaseService {
  static const String boxName = "transactionsBox";

  static Future init() async {
    await Hive.initFlutter();
    await Hive.openBox(boxName);
  }

  static Box getBox() {
    return Hive.box(boxName);
  }

  static Future addTransaction(TransactionModel transaction) async {
    final box = getBox();

    await box.add(transaction.toMap());
  }

  static List<TransactionModel> getTransactions() {
    final box = getBox();

    return box.values.map((e) {
      return TransactionModel.fromMap(Map<String, dynamic>.from(e));
    }).toList();
  }
}