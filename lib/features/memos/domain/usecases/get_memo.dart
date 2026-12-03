import 'package:nihongo_memo/core/common/usecase/usecase.dart';
import 'package:nihongo_memo/features/memos/domain/entities/memo_entity.dart';
import 'package:nihongo_memo/features/memos/domain/repositories/memos_repository.dart';

class GetMemo implements FutureUseCaseWithParams<MemoEntity, String> {
  final MemosRepository repository;
  GetMemo(this.repository);

  @override
  Future<MemoEntity> call(String id) async {
    return await repository.getById(id);
  }

}