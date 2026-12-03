import 'package:nihongo_memo/features/memos/data/data_sources/local/memos_database.dart';
import 'package:nihongo_memo/features/memos/data/models/memo.dart';
import 'package:nihongo_memo/features/memos/domain/entities/memo_entity.dart';
import 'package:nihongo_memo/features/memos/domain/repositories/memos_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'memos_repository_impl.g.dart';

class MemosRepositoryImpl implements MemosRepository {
  final MemosDatabase memoDatabase;
  MemosRepositoryImpl(this.memoDatabase);

  @override
  Future<void> addMemo(MemoEntity memo) async {
    return await memoDatabase.addMemo(Memo.fromEntity(memo));
  }

  @override
  Future<MemoEntity> getById(String id) async {
    return await memoDatabase.getById(id);
  }
}

@Riverpod(keepAlive: true)
MemosRepository memosRepository(Ref ref) {
  final memoDatabase = ref.watch(memosDatabaseProvider);
  return MemosRepositoryImpl(memoDatabase);
}