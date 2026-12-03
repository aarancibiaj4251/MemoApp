import 'package:nihongo_memo/core/common/usecase/usecase.dart';
import 'package:nihongo_memo/features/memos/domain/entities/memo_entity.dart';
import 'package:nihongo_memo/features/memos/domain/repositories/memos_repository.dart';

class AddMemo implements FutureUseCaseWithParams<void, MemoEntity> {
  final MemosRepository repository;
  AddMemo(this.repository);

  @override
  Future<void> call(MemoEntity params) {
    return repository.addMemo(params);
  }

}