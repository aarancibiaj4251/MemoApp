import 'package:nihongo_memo/features/memos/domain/entities/memo_entity.dart';

abstract class MemosRepository {
  Future<MemoEntity> getById(String id);
  Future<void> addMemo(MemoEntity memo);
}