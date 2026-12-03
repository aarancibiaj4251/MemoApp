import 'package:hive_ce_flutter/hive_ce_flutter.dart';
import 'package:nihongo_memo/core/utils/constants.dart';
import 'package:nihongo_memo/features/memos/data/models/memo.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'memos_database.g.dart';

class MemosDatabase {
  MemosDatabase._();
  static final MemosDatabase instance = MemosDatabase._();

  factory MemosDatabase() => instance;

  Future<void> init() async {
    await Hive.openBox(MEMO_ENTITY);
  }

  Future<Memo> getById(String id) async {
    final box = Hive.box(MEMO_ENTITY);
    final memo = box.get(id);
    if (memo != null) {
      return memo as Memo;
    } else {
      throw Exception('Memo not found');
    }
  }

  Future<void> addMemo(Memo memo) async {
    try {
      final box = Hive.box(MEMO_ENTITY);
      await box.put(memo.id, memo);
      await box.flush();
    } catch (e) {
      throw Exception('Failed to add memo');
    }
  }
}

@Riverpod(keepAlive: true)
MemosDatabase memosDatabase(Ref ref) {
  return MemosDatabase();
}